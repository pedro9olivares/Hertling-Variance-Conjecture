# Author rulings

## Conditional theorem scope

On 2026-12-10 the project author approved a conditional theorem with the individually named published inputs listed in [EXTERNAL-INPUTS.md](EXTERNAL-INPUTS.md). The unconditional result requires proving these inputs for the Steenbrink spectrum.

## Residue calculation

On 2026-12-10 the author selected direct residue computation from the weighted Jacobian spectrum. The proof-route difference is recorded in [DEVIATIONS.md](DEVIATIONS.md).

## Exact conditional declaration

On 2026-12-10 the author approved the exact elaborated command `HertlingVariance.counterexample_of_published_results`, together with the complete `Basic` and `SpectrumArithmetic` modules. The single declaration retains both printed conclusions under the shared list of published inputs.

The theorem is bound by [FROZEN-ANCHORS.json](FROZEN-ANCHORS.json). Its literal-definition modules are fixed by [APPROVED-DEFINITIONS.sha256](APPROVED-DEFINITIONS.sha256). Run `shasum -a 256 -c docs/APPROVED-DEFINITIONS.sha256` from the package root to validate those bytes. These two modules contain multiple literal declarations and are audited together as dependencies of the single theorem anchor.
