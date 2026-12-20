# cobol-conformance

**How much of the COBOL standard does your compiler actually implement?**
A tiered conformance suite for COBOL compilers, run by one runner that
produces a machine-readable score and a public compatibility matrix.

Unlike [cobol-in-the-wild](https://github.com/cobolverse/cobol-in-the-wild)
(real-world programs, scored on how far a compiler gets) and
[cobolt](https://github.com/cobolverse/cobolt) (compiler explorer, side-by-side
output), this suite scores compilers **against the standard clause by clause**:
each test names the COBOL feature it exercises, and a compiler passes a test
only if it compiles *and* produces the expected result.

## Tiers

| Tier | Feature area | Tests |
|------|--------------|-------|
| 1 | Program structure, IDENTIFICATION, basic DISPLAY | `tests/tier-1-structure/` |
| 2 | DATA DIVISION: PIC 9/X/A, levels, 77, VALUE | `tests/tier-2-data/` |
| 3 | Procedural: MOVE, IF, PERFORM, COMPUTE | `tests/tier-3-procedural/` |
| 4 | Strings: STRING, UNSTRING, INSPECT | `tests/tier-4-strings/` |
| 5 | Condition names: LEVEL 88, SET | `tests/tier-5-condition-names/` |
| 6 | Tables: OCCURS, subscripts, reference modification | `tests/tier-6-tables/` |

Each tier is a strict superset of the one before: a compiler that passes
tier N is expected to pass tiers 1..N-1. The matrix shows the highest tier
reached plus per-tier percentages.

## A test

One directory per test:

```
tests/tier-3-procedural/010-compute-with-rounded/
  prog.cbl        the program; exit code 0 = pass, nonzero = fail
  expect.txt      expected stdout (exact match, trailing spaces stripped)
  meta.json       {"id", "tier", "feature", "standard": "...", "notes": "..."}
```

## Running

```sh
python runner/conform.py --compiler gnucobol          # compile+run every test
python runner/conform.py --compiler cobol2rust        # via cobol2rust + rustc
python runner/conform.py --compiler gnucobol --tier 3 # stop after tier 3
python runner/conform.py --list-compilers
```

Results land in `results/<compiler>.json`; `results/matrix.md` is regenerated
by the CI (and by `python runner/conform.py --matrix`).

## Adding a compiler backend

Implement `run(prog_path, workdir) -> (exit_code, stdout)` in
`runner/conform.py`. The two built-ins show the pattern: `cobc -x` for
GnuCOBOL, `cobol2rust.py` + `rustc` for cobol2rust. ferrobol and gcobol
backends are welcome — the runner only needs a way to turn `prog.cbl` into
a run.

## Status

Early days: the suite seeds with the feature areas the org's own tools keep
finding bugs in (from crustsmith's feature audit and the ferrobol/cobol2rust
issue trackers), then grows toward standard-clause coverage. See
[AGENTS.md](AGENTS.md) for how to extend it.

## License

MIT — see [LICENSE](LICENSE).
