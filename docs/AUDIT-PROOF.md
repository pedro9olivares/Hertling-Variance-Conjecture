# Independent proof audit

This audit covers the conditional theorem `HertlingVariance.counterexample_of_published_results` and its registered provider. It uses the exact author-approved source and definitions recorded in [the statement audit](AUDIT-STATEMENT.md).

## Declaration and consumption

On 2026-12-11 GPT-6 Sol in `/root/graph_global` reviewed the provider independently of its author. The provider's binder and conclusion text matched the frozen declaration. The canonical elaborated type SHA-256 was `b9f082fb0b64d385e8e458ced6ab38d21d2d2c77bf982d8d4f33b4c12f35100c` for both exports.

| Published input | Application in the checked proof |
| --- | --- |
| Spectrum cardinality | Applied to the weighted transverse model, the Fermat septic, and the chart after spectrum transport. |
| Weighted Jacobian spectrum | Applied to the isolated weighted transverse and Fermat polynomials with the exact positive weights, degrees, and geometric factor pairings. |
| Semiquasihomogeneous Milnor number | Applied along the pencil from the isolated weighted principal part with the two strictly higher-weight terms. |
| Spectrum constancy | Applied to that pencil using the proved isolation and Milnor-number equality for every parameter. |
| Yomdin isolation and Milnor number | Applied to the homogeneous septic, using the exact critical-axis classification, isolated fourth chart, and \(k\geq1\). |
| Yomdin spectrum | Applied to the same cone and chart using the isolated germ supplied by the Milnor-number input. The proof keeps multiplicities by adding the removed packets to both sides. |
| Hertling's equality | Applied to the isolated weighted cases using their checked least and greatest spectral numbers. |
| Spectral symmetry | Applied to each isolated family member to reflect the least spectral number into the greatest. |

The independent proof reviewer checked the Fermat and transverse isolation, the fourth chart identity, the weighted degrees, and the cone critical locus. An earlier independent Sol audit checked the other support modules against the source. The weighted residue multiset with one zero adjoined is seven copies of the complete residue set modulo thirteen. The proof uses that identity to obtain the sum \(-1/13\), then checks both the positive family excess and the exact value at \(k=1\).

- **Independent declaration verdict** PASS for the approved conditional scope.
- **Independent consumption verdict** PASS for all eight inputs.
- **Independent support verdict** PASS.

## Seal and verification

GPT-6 Sol in `/root/statement_review` compared the approved draft to the sealed file. The only Lean change was the registered exact call to the provider with the nine explicit arguments in order. The manifest changed its state to `SEALED`. The two approved definition modules and their hash list were byte-identical to the approved snapshot. **Independent seal verdict** PASS.

The sealed target built under Lean `v4.36.0` in a fresh local verification checkout with separate project build outputs and a private copy of the pinned dependency build. The checked sources were then compared byte for byte with the promoted workspace. The build used `lake --no-cache --wfail build` in the verification checkout and `lake --wfail build` in the workspace.

- The frozen-anchor guard passed and the canonical elaborated type hash was unchanged after sealing.
- The standalone Lean checker replayed all 13 project modules successfully. Each exact module ran in its own process using `replayFromImports` from the pinned toolchain's `LeanChecker.lean`, including the private declaration part. The per-process execution avoided a bulk-replay failure on macOS.
- The bundled `axiom_check.py` scanned 49 project declarations and returned `AXIOM_CHECK: PASS (49)`. An exact exported-theorem probe reported `propext`, `Classical.choice`, and `Quot.sound`.
- The project passed module-header and duplicate-name checks. The bundled frozen-anchor, seal-body, and graph checker suites passed all 117 tests.
- The final source graph was bound to the sealed manifest by SHA-256 and passed the review, complete coverage, reachability, and current-dashboard checks.

The rebuild used the pinned toolchain and reviewed Lean sources, followed by the replay and axiom scan after compilation. The audit assumes that no proof packet ran code during the rebuild outside normal Lean elaboration. The successful checks establish the approved conditional theorem.
