# Lean elaboration after proof cleanup

## 1. Setup and provenance

The follow-up ran on 2026-12-11 from 16:55:28 to 16:56:59 UTC (10:55–10:56 in Mexico City). The post-sweep baseline was `23ec07976e7776a18d84f7bb11ca1a92c6cc58cf`. The follow-up snapshot was `cd0664164c98890697cff2414e051729836d0c21`. Both are local snapshots in the benchmark clone. Both series used the `HertlingVariance` target, arm64 macOS 26.4 with eight logical CPUs, Lean `v4.36.0`, Mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`, two Lean threads, and Python with macOS `wait4` for process accounting.

At the sampled build boundaries, one-minute host load ranged from 2.85 to 4.49 before and 4.18 to 6.22 after. The sandbox prevented process inventory, so the sources of the co-running load are unknown.

## 2. Size snapshot

| Measure | Before | After | Change |
| --- | ---: | ---: | ---: |
| Lean files in the Git tree | 13 | 13 | 0 |
| Files compiled by the target | 13 | 13 | 0 |
| Physical lines | 1,048 | 1,034 | −14 |
| Non-comment code lines | 831 | 816 | −15 |
| Comment-only files excluded | 0 | 0 | 0 |
| Non-module files | 0 | 0 | 0 |

The 15-line reduction is relative to the baseline taken after the 17-import dead-code sweep. The proof pass changed only `Internal.SepticCone` and `Internal.Fermat`.

## 3. Headline measurements

The table compares the medians of three project-only builds per snapshot. The change column uses unrounded observations. Logged module time is Lake’s sum of per-module elapsed times. Implied parallelism is that sum divided by each build’s wall time.

| Measure | Before median | After build 1 | After build 2 | After build 3 | After median | Change |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| Wall time, s | 18.468 | 20.078 | 18.830 | 19.142 | 19.142 | +0.674 s (+3.65%) |
| User CPU, s | 12.996 | 12.031 | 12.095 | 12.436 | 12.095 | −0.901 s (−6.93%) |
| System CPU, s | 8.211 | 7.840 | 7.798 | 7.912 | 7.840 | −0.371 s (−4.52%) |
| CPU utilisation | 114.4% | 99.0% | 105.6% | 106.3% | 105.6% | −8.75 pp |
| Peak RSS, MiB | 1,074.7 | 1,075.1 | 1,074.4 | 1,075.8 | 1,075.1 | +0.4 MiB |
| Logged module sum, s | 20.400 | 20.297 | 20.500 | 21.078 | 20.500 | +0.100 s (+0.49%) |
| Implied parallelism | 1.105× | 1.011× | 1.089× | 1.101× | 1.089× | −0.016× |
| Logged ms per code line | 24.549 | 24.874 | 25.123 | 25.831 | 25.123 | +0.574 ms (+2.34%) |
| Project modules with logged timings | 13/13 | 13/13 | 13/13 | 13/13 | 13/13 | 0 |
| Jobs in Lake’s dependency graph | 4,244 | 4,244 | 4,244 | 4,244 | 4,244 | 0 |

The 0.674 s wall difference is smaller than the within-series spread in either round (3.805 s and 1.248 s). Implied parallelism was close. User CPU fell while the logged module sum rose, and individual module timings moved in both directions. Together with the higher load samples, these are signs of contention affecting the comparison. A size-only estimate using the baseline rate of 24.549 ms per line predicts 0.368 s less logged module work. The observed change was 0.100 s more.

## 4. Build health

All three timed builds exited successfully. Each compiled all 13 project modules and reported zero warnings, errors, or `sorry` warnings. The build watcher observed zero upstream compilations. The 1,831 Mathlib `.olean` files and 289 other dependency `.olean` files stayed populated. The dependency artifact metadata fingerprint matched across both series and the serial profiles.

The workspace build with warnings treated as failures passed separately. Its 13 Lean sources matched the measured snapshot byte for byte. The frozen declaration’s interface hash and both protected definition hashes passed. The axiom checker passed for 49 declarations. Kernel replay passed for `Fermat`, `SepticCone`, `Relative`, and the frozen counterexample export. The longest file has 213 lines and the project uses default heartbeats.

## 5. Heavy tail and ranked modules

| Lake build-time tier | Before count | After count | Change |
| --- | ---: | ---: | ---: |
| At least 10 s | 0 | 0 | 0 |
| At least 20 s | 0 | 0 | 0 |
| At least 30 s | 0 | 0 | 0 |
| At least 40 s | 0 | 0 | 0 |

All 13 modules are ranked by their follow-up median. The table uses Lake’s reported timing precision.

| Rank | Module | Before, s | After, s | Change, s |
| ---: | --- | ---: | ---: | ---: |
| 1 | `SpectrumArithmetic` | 1.300 | 3.400 | +2.100 |
| 2 | `Basic` | 2.700 | 2.500 | −0.200 |
| 3 | `Internal.SepticCone` | 2.100 | 1.900 | −0.200 |
| 4 | `Internal.TransverseModel` | 2.400 | 1.700 | −0.700 |
| 5 | `Internal.RationalSums` | 1.100 | 1.600 | +0.500 |
| 6 | `Internal.Relative` | 1.500 | 1.400 | −0.100 |
| 7 | `Internal.WeightedEndpoints` | 1.200 | 1.200 | 0 |
| 8 | `Internal.Fermat` | 1.800 | 1.200 | −0.600 |
| 9 | `Frozen.CounterexampleOfPublishedResults` | 1.300 | 1.200 | −0.100 |
| 10 | `HertlingVariance` | 1.200 | 1.200 | 0 |
| 11 | `Internal.Residues` | 1.100 | 1.000 | −0.100 |
| 12 | `Internal.Packets` | 1.100 | 1.000 | −0.100 |
| 13 | `Internal.Variance` | 1.000 | 0.997 | −0.003 |

The largest increase is in `SpectrumArithmetic`, whose source is byte-identical across the snapshots. Its serial own-file time fell from 0.989 s to 0.800 s.

## 6. Logged time by directory

The declarations share the `HertlingVariance` namespace. Each subtotal is the median of that group’s total per run. Independent medians can sum differently from the median of the whole build.

| Group | Files | Before, s | After, s | Change, s |
| --- | ---: | ---: | ---: | ---: |
| Public facade | 1 | 1.20 | 1.20 | 0 |
| Core definitions | 2 | 4.30 | 6.10 | +1.80 |
| Frozen export | 1 | 1.30 | 1.20 | −0.10 |
| Internal proofs | 9 | 13.90 | 12.10 | −1.80 |

Using the median module times, the estimated longest import chain is 11.6 s through `SpectrumArithmetic`, `Basic`, `SepticCone`, `Relative`, the frozen export, and the facade. The baseline estimate was 10.4 s and went through `TransverseModel` in place of `SepticCone`. Dividing the logged module sum by the two configured threads gives a work estimate of 10.25 s after and 10.20 s before. Both estimates depend on the observed per-module timings, which include import and compilation I/O.

## 7. Serial warm own-file profiles

Each file was profiled once in each snapshot after the builds. All values in the first table are seconds. The first two columns show both samples. The other columns show the follow-up sample. A dash indicates that Lean reported no total for the category. Lean’s cumulative categories can overlap.

| Module | Wall before → after | Import before → after | Interpretation after | Typeclass inference after | Type checking after | Largest reported elaboration phase after |
| --- | ---: | ---: | ---: | ---: | ---: | --- |
| `HertlingVariance` | 3.099 → 2.046 | 2.650 → 1.650 | 0.330 | — | — | Import |
| `Basic` | 1.557 → 1.308 | 0.882 → 0.709 | 0.400 | 0.144 | 0.018 | Import |
| `Frozen.CounterexampleOfPublishedResults` | 1.402 → 1.241 | 0.858 → 0.695 | 0.361 | 0.073 | 0.003 | Import |
| `Internal.Fermat` | 1.640 → 1.318 | 0.848 → 0.771 | 0.387 | 0.085 | 0.014 | Import |
| `Internal.Packets` | 1.086 → 1.062 | 0.544 → 0.520 | 0.486 | 0.043 | 0.047 | Import |
| `Internal.RationalSums` | 0.892 → 0.814 | 0.492 → 0.452 | 0.262 | 0.011 | 0.008 | Import |
| `Internal.Relative` | 2.169 → 1.503 | 1.370 → 0.742 | 0.443 | 0.096 | 0.016 | Import |
| `Internal.Residues` | 1.024 → 0.920 | 0.536 → 0.485 | 0.355 | 0.017 | 0.063 | Import |
| `Internal.SepticCone` | 1.842 → 1.721 | 0.774 → 0.690 | 0.716 | 0.173 | 0.035 | Tactic interpretation |
| `Internal.TransverseModel` | 1.627 → 1.484 | 0.763 → 0.686 | 0.524 | 0.245 | 0.039 | Import |
| `Internal.Variance` | 1.195 → 0.941 | 0.662 → 0.477 | 0.318 | 0.032 | 0.014 | Import |
| `Internal.WeightedEndpoints` | 1.211 → 1.129 | 0.532 → 0.485 | 0.293 | 0.024 | 0.304 | Import |
| `SpectrumArithmetic` | 0.989 → 0.800 | 0.579 → 0.474 | 0.267 | 0.006 | <0.001 | Import |

The other main cumulative categories for the most expensive local proofs follow, in milliseconds.

| File | Term elaboration | Simplification | Tactic execution | `norm_num` | `ring` |
| --- | ---: | ---: | ---: | ---: | ---: |
| `Internal.Relative` | 28.9 | — | 111.0 | 16.2 | — |
| `Internal.SepticCone` | 16.7 | 54.1 | 81.0 | 63.2 | 43.0 |
| `Internal.TransverseModel` | 11.7 | 137.0 | 61.1 | 31.0 | 25.6 |
| `Internal.Fermat` | 4.2 | 79.2 | 14.4 | 6.3 | — |
| `Internal.WeightedEndpoints` | 9.7 | 0.1 | 40.7 | — | — |

Each follow-up profile reported an import event above 100 ms. The only additional individual event above that threshold was 333 ms in `SepticCone`’s `norm_num` tactic interpretation. The smaller `norm_num` cumulative category measures normalization separately from interpreting the tactic.

## 8. Measured proof changes

I profiled each candidate with its original proof and with a temporary statement-only control in the scratch checkout. After identifying the work in the proof bodies, I tested each change separately with one warm-up and five samples per variant. The samples ran serially in alternating order, with the same dependency artifacts and profile command. The table shows medians of those samples.

| Proof file | Measure | Original | Revised | Change |
| --- | --- | ---: | ---: | ---: |
| `Fermat` | User CPU, s | 1.0634 | 0.8574 | −19.4% |
| `Fermat` | `norm_num`, ms | 32.9 | 10.9 | −66.9% |
| `Fermat` | Simplification, ms | 99.8 | 80.4 | −19.4% |
| `Fermat` | Tactic interpretation, ms | 836 | 677 | −19.0% |
| `Fermat` | Tactic execution, ms | 25.1 | 13.0 | −48.2% |
| `Fermat` | Wall minus reported import time, s | 1.1711 | 0.7980 | −31.9% |
| `SepticCone` | User CPU, s | 1.4477 | 1.4525 | +0.3% |
| `SepticCone` | `norm_num`, ms | 111.0 | 59.7 | −46.2% |
| `SepticCone` | `ring`, ms | 64.9 | 43.9 | −32.4% |
| `SepticCone` | Type checking, ms | 49.5 | 34.2 | −30.9% |
| `SepticCone` | Tactic interpretation, ms | 724 | 754 | +4.1% |
| `SepticCone` | Wall minus reported import time, s | 1.1390 | 1.0720 | −5.9% |

1. **`Fermat` derivative reuse.** The isolation proof formerly simplified each partial derivative once at the origin and again at an arbitrary point. The private lemma `eval_pderiv_fermatSeptic` computes the partial derivative once and supplies the result to both proof branches. Median import time rose from 2.77 s to 4.00 s, and raw median wall time rose from 4.152 s to 4.798 s. The user CPU and local tactic categories support keeping the extraction.
2. **`SepticCone` gradient normalization.** Expanding the four finite coordinates with `simp only` and normalizing the resulting conjunction removes eight `linear_combination` steps from the gradient equivalence. The arithmetic and kernel categories improved and user CPU was essentially flat. Median import fell from 1.540 s to 0.834 s, accounting for much of the raw wall-time change from 2.626 s to 1.970 s.
3. **`WeightedEndpoints` enumeration.** A statement-only probe for the bounds proof reduced file-wide type checking from 293 ms to 201 ms. That estimates the cost of the current proof body. The proof continues to use finite verification. A replacement would need a measurable gain commensurate with the additional proof code.
4. **`RationalSums` tactic import.** A follow-up import scan proposed `Mathlib.Tactic.Ring.RingNF` as a narrower import for the existing `ring` proof. A separate Lean environment check loaded 2,496 modules for the original import list and 2,462 for the variant. Five interleaved A/B pairs gave a user CPU median of 0.553 s with the current import and 0.541 s with the narrower import. Individual import times ranged from 0.637 to 2.440 s on the original and 0.551 to 3.330 s on the variant, with two pairs slower and three faster. I retained the original import because the timings varied widely and the CPU difference was small. The scan also flagged five public re-exports. I kept them to preserve the package interface.
5. **Imports and other tactics.** The unchanged core modules and facade are among the largest import costs in the serial profiles. No file reached the skill’s threshold for an instance cache or broad simplification changes. These measurements support focusing any follow-up on demonstrated downstream import loading.

## 9. Measurement limits

The project-level results establish a warning-free build at both snapshots and a comparison under the observed load. The wall-time difference is inconclusive. The paired A/B tests give stronger evidence about the specific proof phases. Subtracting the reported import phase from wall time is a proxy that still includes other work and waits. A per-file warm profile is one observation per snapshot. All modules were profiled, with repeated samples limited to the two changed files. A monotonic file trend requires at least three snapshots.

Peak RSS is the kernel-reported child maximum. Aggregate concurrent memory, downstream projects, and upstream compilation are outside the measurement scope. The change from the published revision to the post-sweep baseline was verified by building, and this report’s performance comparison starts at that baseline.

## 10. Methodology

The same scratch clone and private copy of the dependency build tree were used throughout. Before each timed run the runner moved only the clone’s own `.lake/build` aside and verified that the dependency artifacts were populated. The benchmark aborted on any upstream compilation event. Before and after both used this command.

```sh
LEAN_NUM_THREADS=2 LAKE_ARTIFACT_CACHE=false LAKE_RESTORE_ARTIFACTS=false \
  LAKE_CACHE_DIR=<scratch>/lake-cache lake --no-cache --wfail build HertlingVariance
```

The runner measured elapsed time with `time.perf_counter()` and captured CPU and RSS with `os.wait4()`. It enumerated the source files from `git ls-tree` at each snapshot and used the skill’s `count_lean_lines.py` for the size tables. The serial measurement used the pinned Lean executable and the clone’s package search path.

```sh
LEAN_PATH="$(lake env printenv LEAN_PATH)" "$(lean --print-prefix)/bin/lean" --profile <project-file.lean>
```

The dependency artifact metadata SHA-256, computed from relative paths, file sizes, and modification times, was `a712e99693d242f3325903f6dce80115eb39c9c28625b0f0fdf4a6caff6e7376` throughout. Raw logs and the runner are in the private scratch directory.

## 11. Pointers

The baseline report records the dead-code sweep and the first complete profile. [Before report](ELABORATION_REPORT_2026-12-11_BEFORE.md)

The local benchmark checkout holds the raw build and profile samples for both rounds and all three A/B comparisons.
