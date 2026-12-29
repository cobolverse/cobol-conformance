# cobol-conformance

**How much of the COBOL standard does your compiler actually implement?**
The answer, for seven compilers and 242 features, is the scoreboard:
**<https://cobolverse.github.io/cobol-conformance/>**, rebuilt every night.

There are two suites here. The **feature probes** (`features/`) feed the
scoreboard: one tiny program per COBOL feature. The **tiers** (`tests/`) are
slightly larger programs in order of difficulty, for a compiler that is just
starting out.

Unlike [cobol-in-the-wild](https://github.com/cobolverse/cobol-in-the-wild)
(real-world programs, scored on how far a compiler gets) and
[cobolt](https://github.com/cobolverse/cobolt) (compiler explorer, side-by-side
output), this suite scores compilers **against the standard clause by clause**:
each test names the COBOL feature it exercises, and a compiler passes a test
only if it compiles *and* produces the expected result.

## Feature probes

```
features/D12.cbl         the program, for one feature
features/D12.out         what it must print
features/D12.in          its standard input, if it reads any
features/features.json   every probe's title, standard, and notes
```

The IDs come from an audit of the features real COBOL programs use, the same
one [cobol2rust's `docs/AUDIT.md`](https://github.com/cobolverse/cobol2rust/blob/main/docs/AUDIT.md)
tracks. Each compiler gets one of four verdicts per probe:

| Verdict | Meaning |
|---|---|
| pass | printed exactly the expected output |
| wrong | ran, printed something else, and gave no warning |
| broken | crashed, or generated code that doesn't build |
| refused | said it doesn't support the program |

```sh
python runner/features.py                     # every compiler it can find
python runner/features.py -v D12              # one feature, with the output
scripts/get-compilers.sh                      # fetch the compilers apt lacks

python runner/features.py --json build/results.json     # and the page itself
python runner/build_site.py build/results.json          # -> build/site
```

GnuCOBOL 3.2 and gcobol 16 come from `apt install gnucobol3 gcobol-16` on
Ubuntu 26.04. `$COBC`, `$GCOBOL`, `$COBOL2RUST`, `$FERROBOL`, `$OUROBOL`,
`$COBASM` and `$GNUCOBOL4_ROOT` point the runner at other builds.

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
python runner/conform.py                              # every compiler it can find
python runner/conform.py --compiler gnucobol          # compile+run every test
python runner/conform.py --compiler cobol2rust        # via cobol2rust + rustc
python runner/conform.py --compiler gnucobol --tier 3 # stop after tier 3
python runner/conform.py --list-compilers
```

Results land in `results/<compiler>.json`; `results/matrix.md` is regenerated
by the CI (and by `python runner/conform.py --matrix`).

## Adding a compiler backend

Subclass `Backend` in `runner/backends.py` and add it to `BACKENDS`: how to
find the compiler, how to build a program, how to run it. Both suites and the
scoreboard then include it. To put it on the published page, install it in
`.github/workflows/pages.yml` or `scripts/get-compilers.sh`.

## Status

The tiers are early days: they seed with the feature areas the org's own tools keep
finding bugs in (from crustsmith's feature audit and the ferrobol/cobol2rust
issue trackers), then grow toward standard-clause coverage. See
[AGENTS.md](AGENTS.md) for how to extend it.

## License

MIT, see [LICENSE](LICENSE). The fonts in `site/fonts/` are under the SIL Open
Font License.
