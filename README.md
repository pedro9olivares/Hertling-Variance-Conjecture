# Conditional Lean formalization of the Hertling variance counterexample

`HertlingVariance.counterexample_of_published_results` proves the counterexample and its family from eight published results in singularity theory, each stated as an explicit Lean hypothesis. The proof checks the polynomial geometry, the spectral residue counts, and the variance calculation. [Published inputs](docs/EXTERNAL-INPUTS.md)

For the first member the theorem gives Milnor number \(1386\), spectral endpoints \(4/7\) and \(24/7\), and variance \(5/21+1/1{,}009{,}008\). For every \(k\geq1\) it gives Milnor number \(1296+90k\), the same endpoints, and a positive variance excess of \(k/[91(7+k)(1296+90k)]\). [Lean theorem](HertlingVariance/Frozen/CounterexampleOfPublishedResults.lean)

An unconditional proof requires constructing the normalized Steenbrink spectrum in Lean, proving the eight inputs, and identifying the dimension of the localized polynomial Jacobian algebra with the analytic Milnor number. [Proof status](docs/PROOF-STATUS.md)

## Build

```sh
lake build
```

The package pins Lean and Mathlib to `v4.36.0`. Import `HertlingVariance` to use the theorem. [Source snapshot](docs/SOURCE.md)

## Source and audit records

- [Dependency graph and generated dashboard](docs/DEPGRAPH.md) and [coverage inventory](docs/DEPGRAPH_COVERAGE.md).
- [Exact author-approved anchor](docs/FROZEN-ANCHORS.json), [author rulings](docs/AUTHOR-RULINGS.md), and [approved definition hashes](docs/APPROVED-DEFINITIONS.sha256).
- [Statement audit](docs/AUDIT-STATEMENT.md), [topology audit](docs/AUDIT-TOPOLOGY.md), and [proof audit](docs/AUDIT-PROOF.md).
- [Source findings](docs/FINDINGS.md) and [deviations](docs/DEVIATIONS.md), including the approved direct residue calculation.
