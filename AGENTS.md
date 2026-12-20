# cobol-conformance -- agent instructions

This repo measures COBOL compilers against each other. Two rules shape
everything here:

1. **GnuCOBOL is the reference.** The CI runs the suite with `--strict`
   against GnuCOBOL: if a test fails there, the *test* is wrong, not the
   compiler. Fix the test (or its `expect.txt`) before anything else.
2. **Other compilers' failures are data.** cobol2rust (and future backends)
   run non-strict; a red cell in the matrix is a finding, not a broken CI.

## Layout

```
tests/tier-N-name/NNN-slug/
    prog.cbl      the test program (fixed format, <= 72 columns)
    expect.txt    exact expected stdout (trailing ws is stripped both sides)
    meta.json     {id, tier, feature, notes}
runner/conform.py  the runner (backends: gnucobol, cobol2rust)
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

## Adding a backend

Subclass `Backend` in `runner/conform.py`: `available()` returns
`(ok, error-message)`; `build_and_run(src, workdir)` returns
`(compile_rc, run_rc, stdout, stderr)` where `compile_rc != 0` means "does
not build" (a fail, not a setup error). Register it in `BACKENDS`, add a CI
job that mirrors `conformance-cobol2rust`, and mention it in the README.
Candidates from the org: ferrobol, cobasm, gcobol (via container).

## Matrix policy

`results/matrix.md` is the public scorecard. Regenerate with `--matrix`;
commit it when it changes meaningfully (new compiler, new tier, a real
fix). Never hand-edit cells.
