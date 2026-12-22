#!/usr/bin/env python3
"""build_site -- the scoreboard page, from the results of runner/features.py.

    python runner/features.py --json build/results.json
    python runner/build_site.py build/results.json      # writes build/site/

site/index.html is the template. The board and the feature table are written
into it here, so the page reads without JavaScript; site/app.js adds the
filters and the details behind each row, from data/scoreboard.json.
"""

import json
import os
import shutil
import sys
from collections import Counter
from html import escape

from backends import ROOT
from features import VERDICTS, load, read

SITE = os.path.join(ROOT, "site")
OUT = os.path.join(ROOT, "build", "site")
WORDS = {"pass": "passes", "wrong": "wrong output", "broken": "breaks", "refused": "refused"}
# Column heads on the board. Vendor syntax and syntax the standard has
# removed share the last column, whatever their family.
HEADS = {"S": "Source", "P": "Program", "D": "Data", "N": "Numbers", "A": "Math",
         "M": "Move", "C": "Flow", "K": "If", "T": "Strings", "B": "Tables", "F": "Files",
         "I": "Call", "O": "Console", "U": "Functions", "R": "Registers"}
SINCE = {"85": "COBOL 85", "2002": "COBOL 2002", "2014": "COBOL 2014", "2023": "COBOL 2023",
         "vendor": "vendor", "removed": "removed"}


def inning(probe):
    return "V" if probe["since"] in ("vendor", "removed") else probe["id"][0]


def board(probes, compilers, results):
    size = Counter(inning(p) for p in probes)
    cols = [c for c in HEADS if size[c]] + ["V"]
    heads = {**HEADS, "V": "Vendor"}
    h = ['<table class="board"><thead><tr><th scope="col">Compiler</th>']
    h += [f'<th scope="col">{heads[c]}</th>' for c in cols]
    h.append('<th scope="col" class="total">Pass</th><th scope="col">Wrong</th>'
             '<th scope="col">Breaks</th><th scope="col">Refused</th></tr></thead><tbody>')
    for c in compilers:
        got = results[c["id"]]
        won = Counter(inning(p) for p in probes if got[p["id"]]["verdict"] == "pass")
        n = Counter(r["verdict"] for r in got.values())
        h.append(f'<tr><th scope="row"><a href="#{c["id"]}">{escape(c["title"])}</a></th>')
        for col in cols:
            k = "full" if won[col] == size[col] else "none" if not won[col] else ""
            h.append(f'<td class="{k}">{won[col]}</td>')
        h.append(f'<td class="total">{n["pass"]}</td>')
        h += [f'<td class="err">{n[v]}</td>' for v in VERDICTS[1:]]
        h.append("</tr>")
    h.append('</tbody><tfoot><tr><th scope="row">Probes</th>')
    h += [f"<td>{size[c]}</td>" for c in cols]
    h.append(f'<td class="total">{len(probes)}</td><td></td><td></td><td></td></tr></tfoot></table>')
    return "".join(h)


def table(spec, compilers, results):
    h = ['<table class="features"><thead><tr><th scope="col">Feature</th>']
    h += [f'<th scope="col">{escape(c["short"])}</th>' for c in compilers]
    h.append("</tr></thead>")
    for fam in spec["families"]:
        probes = [p for p in spec["probes"] if p["id"][0] == fam["id"]]
        h.append(f'<tbody><tr class="family"><th colspan="{len(compilers) + 1}" scope="rowgroup">'
                 f'{escape(fam["name"])}</th></tr>')
        for p in probes:
            # The functions' IDs are their names, which the title says already.
            pid = "U" if p["id"].startswith("U-") else p["id"].split(".")[0]
            old = "" if p["since"] == "85" else f' <span class="since">{SINCE[p["since"]]}</span>'
            h.append(f'<tr class="probe" id="{p["id"]}"><th scope="row">'
                     f'<a href="#{p["id"]}"><span class="pid">{pid}</span> '
                     f'<span class="title">{escape(p["title"])}</span></a>{old}</th>')
            for c in compilers:
                v = results[c["id"]][p["id"]]["verdict"]
                h.append(f'<td data-c="{c["id"]}" data-v="{v}"><i class="{v}" role="img" '
                         f'aria-label="{escape(c["title"])}: {WORDS[v]}" '
                         f'title="{escape(c["title"])}: {WORDS[v]}"></i></td>')
            h.append("</tr>")
        h.append("</tbody>")
    h.append("</table>")
    return "".join(h)


def main():
    with open(sys.argv[1], encoding="utf-8") as f:
        data = json.load(f)
    spec, results, compilers = load(), data["results"], data["compilers"]
    probes = spec["probes"]
    missing = [p["id"] for p in probes for r in results.values() if p["id"] not in r]
    if missing:
        sys.exit(f"build_site: {sys.argv[1]} has no result for {missing[0]}; run every probe")
    for c in compilers:
        c["short"] = c["title"].replace(" snapshot", "").replace(" 3.2", "").replace(" 16", "")
        c["pass"] = sum(r["verdict"] == "pass" for r in results[c["id"]].values())
    compilers.sort(key=lambda c: -c["pass"])

    silent = sum(r["verdict"] == "wrong" for got in results.values() for r in got.values())
    everyone = sum(all(got[p["id"]]["verdict"] == "pass" for got in results.values())
                   for p in probes)
    about = "".join(
        f'<li id="{c["id"]}"><h3><a href="{escape(c["url"])}">{escape(c["title"])}</a></h3>'
        f'<p>{escape(c["about"])}</p><p class="version">{escape(c["version"])}</p></li>'
        for c in compilers)
    skipped = "".join(f'<li><b>{escape(n["title"])}</b> ({escape(n["id"])}). {escape(n["why"])}</li>'
                      for n in spec["not_probed"])
    fill = {"BOARD": board(probes, compilers, results), "TABLE": table(spec, compilers, results),
            "COMPILERS": about, "NOT_PROBED": skipped, "PROBES": len(probes),
            "NCOMPILERS": len(compilers), "EVERYONE": everyone, "SILENT": silent,
            "DATE": data["generated"][:10],
            "OPTIONS": "".join(f'<option value="{c["id"]}">{escape(c["title"])}</option>'
                               for c in compilers)}

    shutil.rmtree(OUT, ignore_errors=True)
    shutil.copytree(SITE, OUT)
    with open(os.path.join(SITE, "index.html"), encoding="utf-8") as f:
        page = f.read()
    for key, value in fill.items():
        page = page.replace("{{" + key + "}}", str(value))
    if "{{" in page:
        sys.exit("build_site: unfilled {{...}} in site/index.html")
    with open(os.path.join(OUT, "index.html"), "w", encoding="utf-8") as f:
        f.write(page)
    os.makedirs(os.path.join(OUT, "data"))
    for p in probes:
        p["source"], p["expected"] = read(p["id"] + ".cbl"), read(p["id"] + ".out")
        if read(p["id"] + ".in"):
            p["input"] = read(p["id"] + ".in")
    with open(os.path.join(OUT, "data", "scoreboard.json"), "w", encoding="utf-8") as f:
        json.dump({"generated": data["generated"], "compilers": compilers, "probes": probes,
                   "results": results}, f, separators=(",", ":"))
    print(f"wrote {OUT}: {len(probes)} probes, {len(compilers)} compilers")


if __name__ == "__main__":
    main()
