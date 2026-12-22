#!/usr/bin/env python3
"""features -- run the feature probes through every compiler and score them.

A probe is features/ID.cbl: one small program for one COBOL feature, with the
output it must print in ID.out (and ID.in on stdin when it reads any).
features/features.json lists them in the order the scoreboard shows them.
IDs are those of the 2026-12-11 COBOL feature audit; a suffix after the dot
is a second form of the same feature.

    python runner/features.py                       # every compiler installed
    python runner/features.py --compiler ferrobol   # one of them
    python runner/features.py -v D12 P02            # some probes, with details
    python runner/features.py --strict              # what CI runs, see below
    python runner/features.py --json out.json       # for the scoreboard page

Verdicts
    pass      built, ran, printed exactly the expected output
    wrong     built and ran, printed something else, and said nothing
    broken    the compiler or its program crashed, or it generated code that
              doesn't build
    refused   the compiler said it doesn't support the program

--strict exits 1 when a compiler is missing, when GnuCOBOL (the reference)
fails a probe that has no "reference_misses" note, or passes one that has.
The other compilers' misses are the data, never an error.
"""

import argparse
import datetime
import json
import os
import re
import shutil
import sys
import tempfile
from collections import Counter
from concurrent.futures import ThreadPoolExecutor

from backends import BACKENDS, ROOT

FEATURES = os.path.join(ROOT, "features")
COPYBOOKS = os.path.join(FEATURES, "copy")
VERDICTS = ("pass", "wrong", "broken", "refused")
PROBE_ENV = {"CONFORM_PROBE": "PROBE-OK"}       # read by O07


def load():
    with open(os.path.join(FEATURES, "features.json"), encoding="utf-8") as f:
        return json.load(f)


def read(name):
    path = os.path.join(FEATURES, name)
    if not os.path.exists(path):
        return ""
    with open(path, encoding="utf-8") as f:
        return f.read()


def norm(text):
    """Trailing blanks and blank lines at the end don't count."""
    return [ln.rstrip() for ln in text.replace("\r", "").rstrip().split("\n")]


def tidy(text, workdir):
    """A compiler's message without this machine's paths, cut to a few lines."""
    text = text.replace(workdir + os.sep, "").replace(os.path.realpath(workdir) + os.sep, "")
    text = re.sub(r"/tmp/cc\w+\.o", "prog.o", text)
    lines = [ln.rstrip() for ln in text.split("\n") if ln.strip()]
    first = next((i for i, ln in enumerate(lines) if re.search(
        r"error|unimplemented|undefined reference", ln, re.I)), 0)
    return "\n".join(ln[:240] for ln in lines[first:first + 6])


def run_probe(backend, probe):
    """{verdict, stdout?, message?} for one probe on one compiler."""
    pid = probe["id"]
    source = read(pid + ".cbl")
    for ours, theirs in backend.names.items():
        source = source.replace(ours, theirs)
    with tempfile.TemporaryDirectory(prefix="probe") as d:
        for book in os.listdir(COPYBOOKS):
            shutil.copy(os.path.join(COPYBOOKS, book), d)
        src = os.path.join(d, "prog.cbl")
        with open(src, "w", encoding="utf-8") as f:
            f.write(source)
        built = backend.build(src, d)
        if not built.ok:
            verdict = "refused" if built.stage == "rejected" else "broken"
            return {"verdict": verdict, "message": tidy(built.error, d)}
        ran = backend.run(src, d, PROBE_ENV, read(pid + ".in"))
        if norm(ran.stdout) == norm(read(pid + ".out")) and ran.rc == probe.get("exit", 0):
            return {"verdict": "pass"}
        out = {"verdict": "wrong", "stdout": "\n".join(norm(ran.stdout))[:1000]}
        if ran.rc != probe.get("exit", 0):
            out["exit"] = ran.rc
        # A signal, or a runtime error of the program's own, isn't silent.
        if ran.rc < 0 or (ran.rc and not probe.get("exit")):
            out["verdict"] = "broken"
            errs = [ln for ln in ran.stderr.split("\n") if not ln.startswith("compiled ")]
            out["message"] = tidy("\n".join(errs), d)
        return out


def reference_problems(probes, results):
    """Why the reference compiler's results mean a probe needs attention."""
    out = []
    for p in probes:
        ok = results[p["id"]]["verdict"] == "pass"
        if not ok and "reference_misses" not in p:
            out.append(f"{p['id']}: GnuCOBOL doesn't pass it; fix the probe, or say why "
                       'in "reference_misses"')
        elif ok and "reference_misses" in p:
            out.append(f"{p['id']}: GnuCOBOL passes it now; drop its \"reference_misses\"")
    return out


def main(argv=None):
    ap = argparse.ArgumentParser(description=__doc__,
                                 formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("ids", nargs="*", metavar="ID", help="probes to run (default: all)")
    ap.add_argument("--compiler", action="append", choices=list(BACKENDS))
    ap.add_argument("--json", metavar="FILE", help="write the results here")
    ap.add_argument("--strict", action="store_true")
    ap.add_argument("--jobs", type=int, default=os.cpu_count() or 2)
    ap.add_argument("-v", "--verbose", action="store_true")
    args = ap.parse_args(argv)

    spec = load()
    probes = [p for p in spec["probes"]
              if not args.ids or p["id"] in args.ids or p["id"].split(".")[0] in args.ids]
    if not probes:
        print("no such probe", file=sys.stderr)
        return 2

    problems, backends = [], []
    for name in args.compiler or BACKENDS:
        b = BACKENDS[name]()
        ok, why = b.available()
        if ok:
            backends.append(b)
        else:
            print(f"skipping {name}: {why}", file=sys.stderr)
            problems.append(f"{name}: {why}")
    if not backends:
        return 2

    with ThreadPoolExecutor(args.jobs) as pool:
        jobs = {(b.name, p["id"]): pool.submit(run_probe, b, p)
                for b in backends for p in probes}
        results = {b.name: {p["id"]: jobs[b.name, p["id"]].result() for p in probes}
                   for b in backends}

    for b in backends:
        got = results[b.name]
        n = Counter(r["verdict"] for r in got.values())
        print(f"{b.title:20} {n['pass']:4}/{len(probes)}  "
              + "  ".join(f"{v} {n[v]}" for v in VERDICTS[1:]))
        if args.verbose:
            for p in probes:
                r = got[p["id"]]
                if r["verdict"] != "pass":
                    print(f"  {r['verdict']:8} {p['id']:16} {p['title']}")
                    for k in ("message", "stdout"):
                        if r.get(k):
                            print("           | " + r[k].replace("\n", "\n           | "))
    if "gnucobol" in results:
        problems += reference_problems(probes, results["gnucobol"])

    if args.json:
        os.makedirs(os.path.dirname(os.path.abspath(args.json)), exist_ok=True)
        with open(args.json, "w", encoding="utf-8") as f:
            json.dump({
                "generated": datetime.datetime.now(datetime.timezone.utc)
                                     .strftime("%Y-%m-%dT%H:%M:%SZ"),
                "compilers": [{"id": b.name, "title": b.title, "url": b.url,
                               "about": b.about, "version": b.version()} for b in backends],
                "results": results}, f, indent=1)
            f.write("\n")
    if args.strict and problems:
        print("\n".join(["", "strict:"] + problems), file=sys.stderr)
        return 1
    return 0


if __name__ == "__main__":
    sys.exit(main())
