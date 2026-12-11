# Statement audit before approval

On 2026-12-10 an independent GPT-6 Sol reviewer checked the proposed `HertlingVariance.counterexample_of_published_results` against the supplied manuscript and the precise published inputs for the authorized conditional theorem. Lean elaborated the complete draft command. Its only warning was the temporary proof hole used for statement review.

The audited statement retains the explicit polynomial, its isolated critical point and Milnor number, both endpoints, and the precise variance in the main theorem. The family clause preserves the quantifier over every integer \(k\geq 1\), the Milnor number, the endpoints, and the strictly positive excess. The Lean parameter is a natural number with the explicit lower bound, which enumerates exactly the source parameter values.

| Input | Classification | Audit of scope |
| --- | --- | --- |
| `spectrum` | RULED | One normalized rational multiset assignment on isolated polynomial germs, shared by both conclusions. Its laws are stated in positive variable count. |
| `spectrumCardinality` | RULED | Positive count of variables, a germ vanishing at zero, and isolated critical point. The cardinality is the local Milnor number. |
| `weightedJacobianSpectrum` | RULED | Positive dimension, isolation, positive weights at most half the weighted degree, and a permutation pairing the shifted Jacobian factors with the geometric sums. |
| `semiquasihomogeneousMilnor` | RULED | Positive dimension, isolated homogeneous principal part, positive weights and degree, and strictly higher-weight perturbation. Isolation and constant Milnor number are conclusions throughout the pencil. |
| `muConstantSpectrum` | RULED | Positive dimension, isolation throughout the complex polynomial pencil, and equality of its Milnor numbers. Spectrum equality is the conclusion. |
| `yomdinMilnor` | RULED | Four variables, degree seven, the critical axis, isolated fourth chart, and \(k\geq1\). The coordinate higher term is nonzero at the sole projective point. Isolation and the Milnor number are conclusions. |
| `yomdinSpectrum` | RULED | The same Yomdin prerequisites and an isolated perturbed germ. The packet equation is a multiset equality with removals added to both sides. |
| `hertlingEquality` | RULED | Positive dimension, isolation, positive weighted homogeneous degree and weights, and the actual spectral extrema. The statement uses the manuscript's centre. |
| `spectralSymmetry` | RULED | Positive dimension and isolation. Reflection is about \(n/2\). |

The conditional statement has nine RULED inputs and zero SOURCE, STANDING, or EXCESS top-level premises. The dependent proof arguments in the input types specify the actual isolated germs. The `spectrum` parameter has an unused value at dimension zero. The normalized analytic spectrum and the finite-length comparison between the localized polynomial and analytic Jacobian algebras remain part of the eventual instantiation.

The audit led to a positive variable-count guard on the published spectrum laws and a requirement that the polynomials vanish at the origin. The local polynomial ring is the localization at the maximal ideal obtained by evaluation at zero. The literal definitions were reviewed and approved with the declaration. The normalized packet uses \(1-\{7a\}\), including value \(1\) at an integral phase. [Author approval](AUTHOR-RULINGS.md#exact-conditional-declaration)
