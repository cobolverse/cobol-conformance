#!/usr/bin/env python3
"""conform -- run the cobol-conformance suite against a COBOL compiler.

Every test is a directory under tests/tier-N-*/ holding prog.cbl, expect.txt
and meta.json.  A test PASSES when the compiler builds it and the program
exits 0 with stdout matching expect.txt.  Output is normalized the way
cobdiff normalizes it: CRLF flattened, trailing whitespace on each line
stripped, trailing blank lines dropped.

Backends
  gnucobol    cobc -x (tool found via $COBC, default "cobc")
  cobol2rust  cobol2rust.py -> rustc (found via $COBOL2RUST or ../cobol2rust/,
              rustc via $RUSTC)

    python runner/conform.py --compiler gnucobol
    python runner/conform.py --compiler gnucobol --compiler cobol2rust --matrix
    python runner/conform.py --compiler gnucobol --strict   # exit 1 on any fail
    python runner/conform.py --list-compilers

Exit status: 0 suite ran (failures are data), 1 with --strict and something
failed, 2 setup error (no compiler/backend).
"""

import argparse
import datetime
import json
import os
import shutil
import subprocess
import sys
import tempfile

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(HERE)
TESTS_DIR = os.path.join(ROOT, "tests")
RESULTS_DIR = os.path.join(ROOT, "results")
TIMEOUT = 60


def norm_output(text):
    """Normalize stdout for comparison (same spirit as cobdiff)."""
    lines = text.replace("\r\n", "\n").replace("\r", "\n").split("\n")
    lines = [ln.rstrip() for ln in lines]
    while lines and lines[-1] == "":
        lines.pop()
    return lines


def discover():
    tests = []
    if not os.path.isdir(TESTS_DIR):
        return tests
    for tier_dir in sorted(os.listdir(TESTS_DIR)):
        tdir = os.path.join(TESTS_DIR, tier_dir)
        if not os.path.isdir(tdir):
            continue
        for name in sorted(os.listdir(tdir)):
            d = os.path.join(tdir, name)
            if not os.path.isfile(os.path.join(d, "prog.cbl")):
                continue
            with open(os.path.join(d, "meta.json")) as f:
                meta = json.load(f)
            tests.append({"dir": d, "name": name, "meta": meta, "tier": meta.get("tier", 0)})
    return tests


class Backend:
    name = "?"

    def available(self):
        return True, ""

    def build_and_run(self, src, workdir):
        """Return (compile_rc, run_rc, stdout, stderr). compile_rc != 0 means
        the program does not build; that is a fail, not a setup error."""
        raise NotImplementedError


class GnuCOBOL(Backend):
    name = "gnucobol"

    def available(self):
        cobc = os.environ.get("COBC", "cobc")
        if shutil.which(cobc):
            return True, ""
        return False, "cobc not found (set $COBC or install GnuCOBOL)"

    def build_and_run(self, src, workdir):
        cobc = os.environ.get("COBC", "cobc")
        exe = os.path.join(workdir, "prog" + (".exe" if os.name == "nt" else ""))
        try:
            b = subprocess.run([cobc, "-x", "-o", exe, src], cwd=workdir,
                               capture_output=True, text=True, timeout=TIMEOUT)
        except subprocess.TimeoutExpired:
            return 124, None, "", "compile timeout"
        if b.returncode != 0:
            return b.returncode, None, "", (b.stderr or b.stdout or "")[-2000:]
        try:
            r = subprocess.run([exe], cwd=workdir, capture_output=True,
                               text=True, timeout=TIMEOUT)
        except subprocess.TimeoutExpired:
            return 0, 124, "", "run timeout"
        return 0, r.returncode, r.stdout, (r.stderr or "")[-2000:]


class Cobol2Rust(Backend):
    name = "cobol2rust"

    def _find(self):
        c2r = os.environ.get("COBOL2RUST")
        if not c2r:
            c2r = os.path.join(ROOT, "..", "cobol2rust", "cobol2rust.py")
            if not os.path.isfile(c2r):
                c2r = shutil.which("cobol2rust.py")
        rustc = os.environ.get("RUSTC", "rustc")
        if not shutil.which(rustc):
            return None, None, "rustc not found (set $RUSTC)"
        if not c2r or not os.path.isfile(c2r):
            return None, None, "cobol2rust.py not found (set $COBOL2RUST or clone ../cobol2rust)"
        return c2r, rustc, ""

    def available(self):
        _, _, err = self._find()
        return (not err), err

    def build_and_run(self, src, workdir):
        c2r, rustc, _ = self._find()
        rs = os.path.join(workdir, "prog.rs")
        exe = os.path.join(workdir, "prog" + (".exe" if os.name == "nt" else ""))
        try:
            b = subprocess.run([sys.executable, c2r, src, "-o", rs], cwd=workdir,
                               capture_output=True, text=True, timeout=TIMEOUT)
        except subprocess.TimeoutExpired:
            return 124, None, "", "cobol2rust timeout"
        if b.returncode != 0:
            return b.returncode, None, "", (b.stderr or b.stdout or "")[-2000:]
        try:
            r = subprocess.run([rustc, "-O", rs, "-o", exe], cwd=workdir,
                               capture_output=True, text=True, timeout=TIMEOUT)
        except subprocess.TimeoutExpired:
            return 0, 124, "", "rustc timeout"
        if r.returncode != 0:
            return 0, r.returncode, "", ("rustc rejected the generated Rust:\n" + (r.stderr or ""))[-2000:]
        try:
            p = subprocess.run([exe], cwd=workdir, capture_output=True,
                               text=True, timeout=TIMEOUT)
        except subprocess.TimeoutExpired:
            return 0, 124, "", "run timeout"
        return 0, 0, p.stdout, (p.stderr or "")[-2000:]


BACKENDS = {"gnucobol": GnuCOBOL, "cobol2rust": Cobol2Rust}


def run_suite(backend, tests, verbose=False):
    results = []
    for t in tests:
        src = os.path.join(t["dir"], "prog.cbl")
        with open(os.path.join(t["dir"], "expect.txt")) as f:
            expected = norm_output(f.read())
        entry = {"id": t["meta"]["id"], "name": t["name"], "tier": t["meta"]["tier"],
                 "feature": t["meta"]["feature"]}
        try:
            with tempfile.TemporaryDirectory() as d:
                compile_rc, run_rc, out, err = backend.build_and_run(src, d)
        except Exception as e:  # noqa: BLE001 - a broken backend run is data
            compile_rc, run_rc, out, err = 2, None, "", f"runner error: {e}"
        if compile_rc != 0:
            entry.update(status="fail", stage="compile", error=err.strip()[-500:])
        elif run_rc != 0:
            entry.update(status="fail", stage="run", error=(err.strip() or f"exit {run_rc}")[-500:])
        else:
            got = norm_output(out)
            if got == expected:
                entry.update(status="pass")
            else:
                entry.update(status="fail", stage="output",
                             error=f"expected {expected!r} got {got!r}")
        results.append(entry)
        mark = "PASS" if entry["status"] == "pass" else "FAIL"
        print(f"[{mark}] {entry['id']} {t['name']}", flush=True)
        if entry["status"] == "fail" and verbose:
            print(f"       {entry.get('stage')}: {entry.get('error', '')}")
    return results


def write_results(compiler, results):
    os.makedirs(RESULTS_DIR, exist_ok=True)
    passed = sum(1 for r in results if r["status"] == "pass")
    doc = {"compiler": compiler,
           "generated": datetime.datetime.now(datetime.timezone.utc)
                        .strftime("%Y-%m-%dT%H:%M:%SZ"),
           "passed": passed, "total": len(results),
           "tests": results}
    path = os.path.join(RESULTS_DIR, f"{compiler}.json")
    with open(path, "w") as f:
        json.dump(doc, f, indent=2)
        f.write("\n")
    return doc


def write_matrix():
    """Regenerate results/matrix.md from every results/*.json."""
    docs = []
    if os.path.isdir(RESULTS_DIR):
        for fn in sorted(os.listdir(RESULTS_DIR)):
            if fn.endswith(".json"):
                with open(os.path.join(RESULTS_DIR, fn)) as f:
                    docs.append(json.load(f))
    tiers = sorted({t["tier"] for d in docs for t in d["tests"]})
    lines = ["# Compatibility matrix",
             "",
             f"_Generated {datetime.datetime.now(datetime.timezone.utc):%Y-%m-%d %H:%M UTC} "
             "by runner/conform.py --matrix. Pass = builds + exit 0 + exact output._",
             ""]
    header = ["| Compiler |"] + [f" Tier {t} |" for t in tiers] + [" Highest tier |", " Total |"]
    sep = ["|---|"] + ["---:|"] * (len(tiers) + 2)
    lines += ["".join(header), "".join(sep)]
    for d in docs:
        row = [f"| {d['compiler']} |"]
        full_tiers = []
        for t in tiers:
            ts = [x for x in d["tests"] if x["tier"] == t]
            p = sum(1 for x in ts if x["status"] == "pass")
            row.append(f" {p}/{len(ts)} |")
            if ts and p == len(ts):
                full_tiers.append(t)
        # highest tier reached = longest unbroken run of fully-passed tiers
        highest = 0
        for t in tiers:
            if t in full_tiers:
                highest = t
            else:
                break
        row.append(f" {highest or '-'} |")
        row.append(f" {d['passed']}/{d['total']} |")
        lines.append("".join(row))
    lines.append("")
    lines.append("Tiers: 1 structure, 2 data, 3 procedural, 4 strings, "
                 "5 condition-names, 6 tables. See tests/ for the suite.")
    path = os.path.join(RESULTS_DIR, "matrix.md")
    os.makedirs(RESULTS_DIR, exist_ok=True)
    with open(path, "w") as f:
        f.write("\n".join(lines) + "\n")
    print(f"wrote {path}")


def main(argv=None):
    ap = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    ap.add_argument("--compiler", action="append", default=None,
                    help=f"backend to run (one of: {', '.join(BACKENDS)}); repeatable")
    ap.add_argument("--tier", type=int, help="only run tests up to this tier")
    ap.add_argument("--matrix", action="store_true",
                    help="regenerate results/matrix.md from all results")
    ap.add_argument("--list-compilers", action="store_true")
    ap.add_argument("--strict", action="store_true",
                    help="exit 1 if any test fails")
    ap.add_argument("-v", "--verbose", action="store_true")
    args = ap.parse_args(argv)

    if args.list_compilers:
        for name, cls in BACKENDS.items():
            ok, err = cls().available()
            print(f"{name}: {'ok' if ok else 'unavailable: ' + err}")
        return 0

    tests = discover()
    if args.tier:
        tests = [t for t in tests if t["meta"]["tier"] <= args.tier]
    if not tests:
        print("no tests found under tests/", file=sys.stderr)
        return 2

    compilers = args.compiler or list(BACKENDS)
    setup_err = False
    for name in compilers:
        cls = BACKENDS.get(name)
        if cls is None:
            print(f"unknown compiler '{name}' (have: {', '.join(BACKENDS)})",
                  file=sys.stderr)
            return 2
        ok, err = cls().available()
        if not ok:
            print(f"setup error: {name}: {err}", file=sys.stderr)
            setup_err = True
    if setup_err:
        return 2

    any_fail = False
    for name in compilers:
        print(f"== {name}: {len(tests)} tests ==")
        results = run_suite(BACKENDS[name](), tests, verbose=args.verbose)
        doc = write_results(name, results)
        print(f"-- {name}: {doc['passed']}/{doc['total']} passed --")
        any_fail |= doc["passed"] != doc["total"]
    if args.matrix:
        write_matrix()
    if args.strict and any_fail:
        return 1
    return 0


if __name__ == "__main__":
    sys.exit(main())
