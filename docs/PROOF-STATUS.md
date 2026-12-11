# Conditional proof status

As of 2026-12-11, the conditional theorem `HertlingVariance.counterexample_of_published_results` is **sealed and independently audited**. The same declaration contains the explicit \(k=1\) counterexample and the family for every \(k\geq1\). The workspace builds with `lake --wfail build`.

## Remaining obligations

The eight [published inputs](EXTERNAL-INPUTS.md) are explicit hypotheses of the sealed theorem. Instantiating them requires the Steenbrink spectrum and the comparison of the localized polynomial Jacobian algebra with the analytic local algebra. The specialized Yomdin results also require connecting the unique projective critical point to the reduced-cone hypothesis of the published statements.

The dependency graph contains 50 nodes and 99 edges, all reachable across the four documented route nodes. The selected proof reaches 39 nodes and eight external leaves. The four additional external leaves and the weighted-monodromy source gap belong to the printed routes. The complete source inventory has 64 entries with 8 exclusions and an empty topology review queue.

## Verified Lean work

| Work | Evidence |
| --- | --- |
| Septic cone, transverse model, and Fermat septic | The exact critical axis, chart, derivative isolation, ordinary and weighted degrees, and the strictly higher weights of the perturbation compile in `Internal.SepticCone`, `Internal.TransverseModel`, and `Internal.Fermat`. |
| Spectral values and finite calculations | `Internal.WeightedEndpoints`, `Internal.Residues`, `Internal.Packets`, and `Internal.Variance` check the Fermat and transverse data, the direct residue calculation, endpoint preservation, and the centered-moment identities. |
| Joint conclusion and use of published inputs | The registered provider applies all eight inputs. Its elaborated type matches the approved anchor. Independent audits checked statement fidelity, application side conditions, and proof-body-only sealing. |
| Verification | The warning-free build, module and duplicate-name guards, graph checks, 13 independent kernel replays, and the bundled axiom scan over 49 project declarations passed. The sealed export uses `propext`, `Classical.choice`, and `Quot.sound`. |

```text
DRAFT_ANCHORS: 0
UNREGISTERED_SORRIES: 0
DRAFT_IMPORT_VIOLATIONS: 0
SEALED_THIS_TURN: 1 HertlingVariance.counterexample_of_published_results
```
