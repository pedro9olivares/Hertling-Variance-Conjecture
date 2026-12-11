# Lean elaboration baseline after the dead-code sweep

## 1. Setup and provenance

The measurements ran on 2026-12-11 from 16:43:41 to 16:45:17 UTC (10:43–10:45 in Mexico City). The host was arm64 macOS 26.4 with eight logical CPUs. Lean was pinned to `v4.36.0` and Mathlib to `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`. The published starting point was `061b5f63c295f938222039c2755dd63f466c96b8`, and the measured post-sweep snapshot was `23ec07976e7776a18d84f7bb11ca1a92c6cc58cf` in a private local benchmark clone.

The benchmark used two Lean threads and macOS `wait4` to record wall time, user and system CPU, and peak RSS. The sandbox denied the BSD `time -l` system query, and GNU `time` was unavailable. Process inventory was also unavailable. The one-minute host load ranged from 2.85 to 4.49 at the sampled build boundaries.

The dead-code sweep scanned source references for 60 named declarations, including 14 private helpers. Every private helper had an in-package reference. The sole declaration with no internal caller was the public counterexample, which is the package export. `lake shake --keep-public HertlingVariance` identified redundant imports. A warning-free full build accepted the removal of 17 proof-only tactic imports across `Fermat`, `Packets`, `Relative`, `Residues`, `SepticCone`, `TransverseModel`, `Variance`, and `WeightedEndpoints`. The sweep preserved the public imports and the approved definitions. This report measures the state **after** those deletions.

## 2. Size snapshot

| Measure | Baseline |
| --- | ---: |
| Lean files in the Git tree | 13 |
| Files reached by the `HertlingVariance` target | 13 |
| Physical lines | 1,048 |
| Non-comment code lines | 831 |
| Comment-only files excluded | 0 |
| Non-module files | 0 |

The target is the top-level facade and reaches the frozen declaration and all nine proof modules. The build log confirms complete coverage. The dependency inputs contained 1,831 Mathlib `.olean` files and 289 `.olean` files across the other packages. Their artifact metadata fingerprint was unchanged across all three builds and the profiles.

## 3. Headline measurements

The headline column is the median of three clean project-only rebuilds. CPU and RSS medians are taken independently. The logged module sum is Lake’s sum of per-module elapsed times.

| Measure | Build 1 | Build 2 | Build 3 | Median |
| --- | ---: | ---: | ---: | ---: |
| Wall time, s | 22.06 | 18.25 | 18.47 | 18.47 |
| User CPU, s | 13.13 | 12.89 | 13.00 | 13.00 |
| System CPU, s | 8.21 | 7.99 | 8.66 | 8.21 |
| CPU utilisation | 96.7% | 114.4% | 117.3% | 114.4% |
| Peak RSS, MiB | 1,074.7 | 1,074.1 | 1,080.2 | 1,074.7 |
| Logged module sum, s | 22.28 | 20.25 | 20.40 | 20.40 |
| Implied parallelism | 1.01× | 1.11× | 1.10× | 1.10× |
| Logged ms per code line | 26.82 | 24.37 | 24.55 | 24.55 |
| Project modules with logged timings | 13/13 | 13/13 | 13/13 | 13/13 |
| Jobs in Lake’s full dependency graph | 4,244 | 4,244 | 4,244 | 4,244 |

## 4. Build health

All three runs exited successfully with zero warnings, errors, or `sorry` warnings. Each compiled exactly the 13 project modules. The existing `.olean` inputs were reused throughout. Every project source is a Lean module. The largest proof file is 213 lines, and the package uses the default heartbeat settings.

## 5. Heavy tail and ranked modules

| Lake build time tier | File count at median |
| --- | ---: |
| At least 10 s | 0 |
| At least 20 s | 0 |
| At least 30 s | 0 |
| At least 40 s | 0 |

The package has 13 modules, so the ranking lists the complete set. Times are per-module medians rounded as in the Lake logs.

| Rank | Module | Median logged s |
| ---: | --- | ---: |
| 1 | `Basic` | 2.70 |
| 2 | `Internal.TransverseModel` | 2.40 |
| 3 | `Internal.SepticCone` | 2.10 |
| 4 | `Internal.Fermat` | 1.80 |
| 5 | `Internal.Relative` | 1.50 |
| 6 | `SpectrumArithmetic` | 1.30 |
| 7 | `Frozen.CounterexampleOfPublishedResults` | 1.30 |
| 8 | `Internal.WeightedEndpoints` | 1.20 |
| 9 | `HertlingVariance` | 1.20 |
| 10 | `Internal.RationalSums` | 1.10 |
| 11 | `Internal.Packets` | 1.10 |
| 12 | `Internal.Residues` | 1.10 |
| 13 | `Internal.Variance` | 1.00 |

## 6. Logged time by directory

All declarations share the `HertlingVariance` namespace. The directory breakdown is the median of each run’s group subtotal. Independent medians can sum differently from the median of the whole build.

| Group | Files | Median logged s |
| --- | ---: | ---: |
| Public facade | 1 | 1.20 |
| Core definitions | 2 | 4.30 |
| Frozen export | 1 | 1.30 |
| Internal proofs | 9 | 13.90 |

Using the median module times, the estimated longest project import chain is 10.4 s through `SpectrumArithmetic`, `Basic`, `TransverseModel`, `Relative`, the frozen export, and the facade. Dividing the median summed module work by the two configured threads gives 10.2 s. The observed wall time also reflects Lake overhead, scheduling and import I/O.

## 7. Serial warm own-file profiles

Each file was profiled once after the builds, in Git-tree order. Values are seconds. Lean’s category totals can overlap.

| File | Wall | Import | Interpretation | Typeclass inference | Type checking | Main local observation |
| --- | ---: | ---: | ---: | ---: | ---: | --- |
| `HertlingVariance.lean` | 3.099 | 2.650 | 0.382 | — | — | Facade import dominates. |
| `Basic` | 1.557 | 0.882 | 0.482 | 0.150 | 0.018 | Import and definition setup dominate. |
| `Frozen.CounterexampleOfPublishedResults` | 1.402 | 0.858 | 0.388 | 0.059 | 0.002 | The frozen statement takes 0.028 s in the term elaboration category. |
| `Internal.Fermat` | 1.640 | 0.848 | 0.522 | 0.101 | 0.016 | Two batches of coordinate derivative simplification. |
| `Internal.Packets` | 1.086 | 0.544 | 0.463 | 0.046 | 0.050 | Ring normalization totals 0.050 s. |
| `Internal.RationalSums` | 0.892 | 0.492 | 0.308 | 0.011 | 0.009 | The single arithmetic induction is small. |
| `Internal.Relative` | 2.169 | 1.370 | 0.452 | 0.105 | 0.019 | Import load dominates assembly. |
| `Internal.Residues` | 1.024 | 0.536 | 0.411 | 0.019 | 0.075 | Finite residue verification is small. |
| `Internal.SepticCone` | 1.842 | 0.774 | 0.620 | 0.204 | 0.052 | `norm_num` totals 0.118 s and `ring` totals 0.077 s. |
| `Internal.TransverseModel` | 1.627 | 0.763 | 0.565 | 0.267 | 0.042 | Simplification totals 0.148 s. |
| `Internal.Variance` | 1.195 | 0.662 | 0.368 | 0.035 | 0.016 | The aggregate rational calculation is small. |
| `Internal.WeightedEndpoints` | 1.211 | 0.532 | 0.311 | 0.026 | 0.318 | One kernel type-check event took 0.103 s. |
| `SpectrumArithmetic` | 0.989 | 0.579 | 0.329 | 0.006 | <0.001 | The arithmetic definitions are small. |

The other main cumulative categories for the most expensive local proofs follow, in milliseconds. A dash indicates that Lean reported no total for the category.

| File | Term elaboration | Simplification | Tactic execution | `norm_num` | `ring` |
| --- | ---: | ---: | ---: | ---: | ---: |
| `Internal.Relative` | 32.7 | — | 123.0 | 18.2 | — |
| `Internal.SepticCone` | 23.8 | 48.2 | 93.8 | 118.0 | 76.6 |
| `Internal.TransverseModel` | 13.3 | 148.0 | 66.9 | 35.6 | 26.9 |
| `Internal.Fermat` | 3.5 | 100.0 | 22.4 | 28.3 | — |
| `Internal.WeightedEndpoints` | 10.5 | 0.1 | 44.7 | — | — |

Each file reported an import event above 100 ms. The only additional individual event above that cutoff in these logs was the 103 ms kernel event in `WeightedEndpoints`. The comparatively high facade sample motivated preserving its import structure.

## 8. Findings ranked by actionability

1. **Shared derivative calculation in `Fermat`**. Its isolation proof simplifies the same four polynomial partials in both the origin proof and the arbitrary-point proof. A standalone derivative lemma can do that work once. This is a local proof experiment with the same statement and side conditions.
2. **Repeated normalization in `SepticCone`**. Its gradient equivalence specializes finite-coordinate derivatives in both directions. A single explicit finite-coordinate normalization is a candidate for a proof-only A/B test.
3. **Fermat enumeration in `WeightedEndpoints`**. The measurable kernel work warrants a proof-body probe. The upper endpoint, bounds, and cardinality currently use finite lists with 1,296 entries. A structural proof would need to justify its extra complexity with a repeatable timing gain.
4. **Fixed import load**. The facade and frozen export primarily deserialize their dependencies. The protected imports and definition bytes are part of the approved interface. Typeclass and simplification totals are below the skill’s thresholds for caches or a broad `simp only` sweep.

This snapshot records measurements before the proof-performance edits.

## 9. Measurement limits

The 3.8-second spread in baseline build wall times limits the resolution of a single rebuild. The first run used more wall time with comparable CPU and achieved less parallelism. Estimates based on logged module times include module import and compilation work. The warm-file categories overlap and do not account for all wait time. Peak RSS is the kernel-reported child maximum, not aggregate concurrent memory. The benchmark did not measure downstream projects or a full Mathlib rebuild.

## 10. Methodology

The published project was cloned under `/private/tmp` and the prebuilt dependency tree was copied into the clone. Before each timed build, the runner moved the clone’s own `.lake/build` out of the way. No dependency paths were invalidated. The runner monitored the log for compilation outside the project and rechecked dependency artifact metadata after each run. The timed invocation was

```sh
LEAN_NUM_THREADS=2 LAKE_ARTIFACT_CACHE=false LAKE_RESTORE_ARTIFACTS=false \
  LAKE_CACHE_DIR=<scratch>/lake-cache lake --no-cache --wfail build HertlingVariance
```

The warm profiles used the pinned toolchain executable with the clone’s `LEAN_PATH` from `lake env printenv LEAN_PATH`.

```sh
lean --profile <project-file.lean>
```

The runner used `time.perf_counter()` around the child and `os.wait4()` for CPU and RSS. It derived the file set from `git ls-tree` and used the skill’s `count_lean_lines.py` at the recorded snapshot. Per-module times came from the `Built` lines with both millisecond and second units accepted.

## 11. Pointers

This was the first timed elaboration report for the project. The follow-up report gives the paired comparison and the proof-level A/B tests. [After report](ELABORATION_REPORT_2026-12-11_AFTER.md)

The local benchmark checkout holds the full per-build measurements and phase totals in `before/metrics.json`.
