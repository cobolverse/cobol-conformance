# cobol-conformance -- agent instructions

This repo measures COBOL compilers against each other. Two rules shape
everything here:

1. **GnuCOBOL is the reference.** The CI runs the suite with `--strict`
   against GnuCOBOL: if a test fails there, the *test* is wrong, not the
   compiler. Fix the test (or its `expect.txt`) before anything else.
2. **Other compilers' failures are data.** cobol2rust and the rest
   run non-strict; a red cell in the matrix is a finding, not a broken CI.

## Layout

```
tests/tier-N-name/NNN-slug/
    prog.cbl      the test program (fixed format, <= 72 columns)
    expect.txt    exact expected stdout (trailing ws is stripped both sides)
    meta.json     {id, tier, feature, notes}
features/          one probe per COBOL feature: ID.cbl, ID.out, maybe ID.in
    features.json  their titles, standards and notes, in page order
    copy/          copybooks the probes COPY
runner/backends.py    the compilers: find, build, run
runner/conform.py     runs tests/
runner/features.py    runs features/ (--strict is what CI runs)
runner/build_site.py  results -> build/site, the public scoreboard
site/                 the page's template, style and script
scripts/get-compilers.sh  builds the compilers apt lacks, into deps/
results/           generated: <compiler>.json + matrix.md (gitignored except matrix)
```

## Adding a test

1. New directory under the right `tests/tier-N-*/`, numbered after the
   existing ones (`NNN` keeps sort order; pick the next free number in that
   tier).
2. `prog.cbl` in **fixed format**: column 7 indicator (`*` comment),
   division/paragraph headers in area A (col 8), statements in area B
   (col 12+), never past column 72, continuations use `-` in column 7.
   `PROGRAM-ID` must be unique across the suite (`CONF0NNN`).
3. Derive `expect.txt` by running the program **on GnuCOBOL**, then reason
   about whether any other compiler could legitimately differ. Keep programs
   deterministic: no ACCEPT, no dates, no randomness, no file I/O yet.
4. `meta.json`: id `T<tier>-<NNN>`, the tier, a one-line `feature`, and
   `notes` for anything a compiler maintainer would want to know.
5. Run `python runner/conform.py --compiler gnucobol --strict` locally (or
   let CI do it) before pushing.

## Adding a feature probe

1. `features/ID.cbl`, fixed format, at most 72 columns, `PROGRAM-ID` unique.
   Use the audit's ID; a second form of a feature is `ID.word`.
2. **One feature per probe.** Everything else in it should be plain enough
   that a miss can only mean that feature. MOVE to a `PIC X` item before
   DISPLAY rather than displaying signed or edited numbers.
3. Write `ID.out` by hand from the standard, *then* run it. If GnuCOBOL
   differs, find out which of you is wrong. If GnuCOBOL is, keep the right
   output and say why in `reference_misses`.
4. Avoid what the standard leaves to the implementor. If compilers can
   legitimately differ, it isn't a probe.
5. Add it to `features.json`: `since` is the standard that introduced it
   (`85`, `2002`, `2014`, `2023`), `vendor`, or `removed`.
6. `python runner/features.py -v ID`, then `--strict`.

## Adding a backend

Subclass `Backend` in `runner/backends.py` (its docstring has the interface),
register it in `BACKENDS`, and have `scripts/get-compilers.sh` or
`.github/workflows/pages.yml` install it. `build()` must tell a refusal
(`rejected`) from a crash or bad generated code (`broken`).

## Published results

The scoreboard at <https://cobolverse.github.io/cobol-conformance/> is the
public scorecard. It is built from a fresh run every time; no result on it is
typed in. `results/matrix.md` is the tier suite's summary, from
`conform.py --matrix`. Never hand-edit either.
