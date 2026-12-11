# Proof dependency graph

GRAPH_VERSION: 4
ROOTS: counterexample.relative
CORPUS: sources/main.tex sha256:fdbbbe1de4009d76bbb030bf4b7dcbe23f41e8b1bca8747214882a255b5a3f10; source selection and rulings in docs/SOURCE.md and docs/AUTHOR-RULINGS.md
CONVENTIONS: Spectrum is a rational multiset, normalized by reflection a ↦ r−a. Milnor numbers are local. k is a positive integer and β lies in (0,1].
STANDING_ASSUMPTIONS: -
EXTERNAL_POLICY: Published results are leaf nodes. The eight approved hypotheses of the relative theorem are listed in docs/EXTERNAL-INPUTS.md. The printed and selected alternative routes are visible.
FROZEN_ANCHORS: counterexample.relative
FROZEN_MANIFEST: docs/FROZEN-ANCHORS.json | sha256:ae5e6be936da4d481a01876725d035feb08c4d36c3238c4483e0050b2b5c7c5f
WRITER: orchestrator
GLOBAL_REVIEWER: sol-global-topology
GLOBAL_REVIEW_REF: docs/AUDIT-TOPOLOGY.md

Each edge points from a result to a prerequisite it uses. An individual route suffices for a node with alternatives.

## Nodes

NODE: ext.spectrum-size
KIND: external
TITLE: Spectrum cardinality
STATEMENT_SOURCE: external:Steenbrink85#sec2.1
PROOF_SOURCE: external:Steenbrink85#sec2.1
CONTRACT_ID: ext.spectrum-size
CONTRACT_VERSION: 1
SOURCE_HYPOTHESES: Isolated complex hypersurface germ
SOURCE_QUANTIFIERS: universally over the stated class of germs or families
SOURCE_CONCLUSION: The spectrum has cardinality equal to the Milnor number.
CONSTANT_SCOPE: one coherent normalization of the spectrum
FROZEN_FILE: -
FROZEN_DECL: -
FROZEN_ANCHOR_ID: -
FROZEN_ABI_SHA256: -
DEPS: -
ROUTES: -
ROUTE_FOR: -
TOPOLOGY_STATUS: REVIEWED
EXTRACTOR: orchestrator
REVIEWER: sol-topology-slices
LEAN_STATUS: EXTERNAL
LEAN_REF: -
LEAN_NOTE: -
NOTE: See docs/EXTERNAL-INPUTS.md line 7.

NODE: ext.weighted-spectrum
KIND: external
TITLE: Weighted Jacobian spectrum
STATEMENT_SOURCE: external:Her01#eq7.12
PROOF_SOURCE: external:Her01#eq7.12
CONTRACT_ID: ext.weighted-spectrum
CONTRACT_VERSION: 1
SOURCE_HYPOTHESES: Isolated weighted homogeneous germ with positive normalized weights
SOURCE_QUANTIFIERS: universally over the stated class of germs or families
SOURCE_CONCLUSION: The shifted weighted Jacobian Hilbert series gives the spectrum with multiplicities.
CONSTANT_SCOPE: one coherent normalization of the spectrum
FROZEN_FILE: -
FROZEN_DECL: -
FROZEN_ANCHOR_ID: -
FROZEN_ABI_SHA256: -
DEPS: -
ROUTES: -
ROUTE_FOR: -
TOPOLOGY_STATUS: REVIEWED
EXTRACTOR: orchestrator
REVIEWER: sol-topology-slices
LEAN_STATUS: EXTERNAL
LEAN_REF: -
LEAN_NOTE: -
NOTE: See docs/EXTERNAL-INPUTS.md line 8.

NODE: ext.semiweighted
KIND: external
TITLE: Semiquasihomogeneous Milnor number
STATEMENT_SOURCE: external:BGM10#prop3.7
PROOF_SOURCE: external:BGM10#prop3.7
CONTRACT_ID: ext.semiweighted
CONTRACT_VERSION: 1
SOURCE_HYPOTHESES: Isolated weighted homogeneous principal part and perturbing terms of strictly higher weight
SOURCE_QUANTIFIERS: universally over the stated class of germs or families
SOURCE_CONCLUSION: Higher-weight perturbations remain isolated and preserve the principal part's Milnor number.
CONSTANT_SCOPE: one coherent normalization of the spectrum
FROZEN_FILE: -
FROZEN_DECL: -
FROZEN_ANCHOR_ID: -
FROZEN_ABI_SHA256: -
DEPS: -
ROUTES: -
ROUTE_FOR: -
TOPOLOGY_STATUS: REVIEWED
EXTRACTOR: orchestrator
REVIEWER: sol-topology-slices
LEAN_STATUS: EXTERNAL
LEAN_REF: -
LEAN_NOTE: -
NOTE: See docs/EXTERNAL-INPUTS.md line 9.

NODE: ext.mu-constant
KIND: external
TITLE: Spectrum constancy
STATEMENT_SOURCE: external:Var82#theorem2
PROOF_SOURCE: external:Var82#theorem2
CONTRACT_ID: ext.mu-constant
CONTRACT_VERSION: 1
SOURCE_HYPOTHESES: An analytic deformation of isolated hypersurface singularities with constant Milnor number
SOURCE_QUANTIFIERS: universally over the stated class of germs or families
SOURCE_CONCLUSION: The spectrum stays constant along a connected Milnor-number-constant deformation.
CONSTANT_SCOPE: one coherent normalization of the spectrum
FROZEN_FILE: -
FROZEN_DECL: -
FROZEN_ANCHOR_ID: -
FROZEN_ABI_SHA256: -
DEPS: -
ROUTES: -
ROUTE_FOR: -
TOPOLOGY_STATUS: REVIEWED
EXTRACTOR: orchestrator
REVIEWER: sol-topology-slices
LEAN_STATUS: EXTERNAL
LEAN_REF: -
LEAN_NOTE: -
NOTE: See docs/EXTERNAL-INPUTS.md line 10.

NODE: ext.yomdin-milnor
KIND: external
TITLE: Yomdin isolation and Milnor number
STATEMENT_SOURCE: external:ALM06#p18
PROOF_SOURCE: external:ALM06#p18
CONTRACT_ID: ext.yomdin-milnor
CONTRACT_VERSION: 1
SOURCE_HYPOTHESES: Reduced degree-d tangent cone with finitely many projective singular points, and the degree-(d+k) term avoids those points
SOURCE_QUANTIFIERS: universally over the stated class of germs or families
SOURCE_CONCLUSION: A Yomdin perturbation has an isolated critical point and Milnor number (d−1)^r plus k times the sum of the transverse Milnor numbers.
CONSTANT_SCOPE: one coherent normalization of the spectrum
FROZEN_FILE: -
FROZEN_DECL: -
FROZEN_ANCHOR_ID: -
FROZEN_ABI_SHA256: -
DEPS: -
ROUTES: -
ROUTE_FOR: -
TOPOLOGY_STATUS: REVIEWED
EXTRACTOR: orchestrator
REVIEWER: sol-topology-slices
LEAN_STATUS: EXTERNAL
LEAN_REF: -
LEAN_NOTE: -
NOTE: See docs/EXTERNAL-INPUTS.md line 11.

NODE: ext.yomdin-spectrum
KIND: external
TITLE: Spectrum of admissible Yomdin perturbations
STATEMENT_SOURCE: external:ALM06#theorem1.4
PROOF_SOURCE: external:ALM06#theorem1.4
CONTRACT_ID: ext.yomdin-spectrum
CONTRACT_VERSION: 1
SOURCE_HYPOTHESES: Yomdin germ with tangent cone and admissible higher term
SOURCE_QUANTIFIERS: universally over the stated class of germs or families
SOURCE_CONCLUSION: The spectrum consists of the Fermat term with the old packet contributions replaced by the perturbation packets in the normalized form of Dimca–Saito.
CONSTANT_SCOPE: one coherent normalization of the spectrum
FROZEN_FILE: -
FROZEN_DECL: -
FROZEN_ANCHOR_ID: -
FROZEN_ABI_SHA256: -
DEPS: -
ROUTES: -
ROUTE_FOR: -
TOPOLOGY_STATUS: REVIEWED
EXTRACTOR: orchestrator
REVIEWER: sol-topology-slices
LEAN_STATUS: EXTERNAL
LEAN_REF: -
LEAN_NOTE: -
NOTE: See docs/EXTERNAL-INPUTS.md line 12.

NODE: ext.saito-generic
KIND: external
TITLE: Spectrum for general linear perturbation
STATEMENT_SOURCE: external:Sai91#theorem2.5
PROOF_SOURCE: external:Sai91#theorem2.5
CONTRACT_ID: ext.saito-generic
CONTRACT_VERSION: 1
SOURCE_HYPOTHESES: Germ with a one-dimensional critical locus and a sufficiently general linear form, with the perturbation power at least Saito’s threshold R
SOURCE_QUANTIFIERS: universally over the stated class of germs or families
SOURCE_CONCLUSION: The spectrum of the perturbed germ is the cone spectrum plus the generic perturbation correction.
CONSTANT_SCOPE: one coherent normalization of the spectrum
FROZEN_FILE: -
FROZEN_DECL: -
FROZEN_ANCHOR_ID: -
FROZEN_ABI_SHA256: -
DEPS: -
ROUTES: -
ROUTE_FOR: -
TOPOLOGY_STATUS: REVIEWED
EXTRACTOR: orchestrator
REVIEWER: sol-topology-slices
LEAN_STATUS: EXTERNAL
LEAN_REF: -
LEAN_NOTE: -
NOTE: External input of a printed route only. It is outside the eight hypotheses of the conditional theorem.

NODE: ext.homogeneous-threshold
KIND: external
TITLE: Threshold for the homogeneous case
STATEMENT_SOURCE: external:DS14#remark3.9-after-eq3.9.4
PROOF_SOURCE: external:DS14#remark3.9-after-eq3.9.4
CONTRACT_ID: ext.homogeneous-threshold
CONTRACT_VERSION: 1
SOURCE_HYPOTHESES: Homogeneous degree-d cone and the generic linear perturbation of Saito’s formula
SOURCE_QUANTIFIERS: universally over the stated class of germs or families
SOURCE_CONCLUSION: Saito’s perturbation threshold R equals the homogeneous degree d, so the correction is valid for k≥0.
CONSTANT_SCOPE: one coherent normalization of the spectrum
FROZEN_FILE: -
FROZEN_DECL: -
FROZEN_ANCHOR_ID: -
FROZEN_ABI_SHA256: -
DEPS: -
ROUTES: -
ROUTE_FOR: -
TOPOLOGY_STATUS: REVIEWED
EXTRACTOR: orchestrator
REVIEWER: sol-topology-slices
LEAN_STATUS: EXTERNAL
LEAN_REF: -
LEAN_NOTE: -
NOTE: External input of a printed route only. It is outside the eight hypotheses of the conditional theorem.

NODE: ext.steenbrink-cone
KIND: external
TITLE: Spectrum of the homogeneous cone
STATEMENT_SOURCE: external:Steenbrink89#theorem6.1
PROOF_SOURCE: external:Steenbrink89#theorem6.1
CONTRACT_ID: ext.steenbrink-cone
CONTRACT_VERSION: 1
SOURCE_HYPOTHESES: Homogeneous polynomial with one-dimensional singular locus
SOURCE_QUANTIFIERS: universally over the stated class of germs or families
SOURCE_CONCLUSION: The homogeneous cone spectrum is the smooth homogeneous baseline with the old transverse contributions removed.
CONSTANT_SCOPE: one coherent normalization of the spectrum
FROZEN_FILE: -
FROZEN_DECL: -
FROZEN_ANCHOR_ID: -
FROZEN_ABI_SHA256: -
DEPS: -
ROUTES: -
ROUTE_FOR: -
TOPOLOGY_STATUS: REVIEWED
EXTRACTOR: orchestrator
REVIEWER: sol-topology-slices
LEAN_STATUS: EXTERNAL
LEAN_REF: -
LEAN_NOTE: -
NOTE: External input of a printed route only. It is outside the eight hypotheses of the conditional theorem.

NODE: ext.hertling
KIND: external
TITLE: Hertling's equality
STATEMENT_SOURCE: external:Her01#theorem1.1
PROOF_SOURCE: external:Her01#theorem1.1
CONTRACT_ID: ext.hertling
CONTRACT_VERSION: 1
SOURCE_HYPOTHESES: Weighted homogeneous isolated complex hypersurface germ
SOURCE_QUANTIFIERS: universally over the stated class of germs or families
SOURCE_CONCLUSION: The spectral variance is one twelfth of the spectral width.
CONSTANT_SCOPE: one coherent normalization of the spectrum
FROZEN_FILE: -
FROZEN_DECL: -
FROZEN_ANCHOR_ID: -
FROZEN_ABI_SHA256: -
DEPS: -
ROUTES: -
ROUTE_FOR: -
TOPOLOGY_STATUS: REVIEWED
EXTRACTOR: orchestrator
REVIEWER: sol-topology-slices
LEAN_STATUS: EXTERNAL
LEAN_REF: -
LEAN_NOTE: -
NOTE: See docs/EXTERNAL-INPUTS.md line 13.

NODE: ext.symmetry
KIND: external
TITLE: Spectral symmetry
STATEMENT_SOURCE: external:Her01#spectral-symmetry
PROOF_SOURCE: external:Her01#spectral-symmetry
CONTRACT_ID: ext.symmetry
CONTRACT_VERSION: 1
SOURCE_HYPOTHESES: Isolated complex hypersurface germ in r variables
SOURCE_QUANTIFIERS: universally over the stated class of germs or families
SOURCE_CONCLUSION: Reflection a ↦ r−a preserves the spectrum with multiplicities in the manuscript's normalization.
CONSTANT_SCOPE: one coherent normalization of the spectrum
FROZEN_FILE: -
FROZEN_DECL: -
FROZEN_ANCHOR_ID: -
FROZEN_ABI_SHA256: -
DEPS: -
ROUTES: -
ROUTE_FOR: -
TOPOLOGY_STATUS: REVIEWED
EXTRACTOR: orchestrator
REVIEWER: sol-topology-slices
LEAN_STATUS: EXTERNAL
LEAN_REF: -
LEAN_NOTE: -
NOTE: See docs/EXTERNAL-INPUTS.md line 14.

NODE: ext.milnor-bouquet
KIND: external
TITLE: Milnor fibre bouquet theorem
STATEMENT_SOURCE: external:Mil68#theorems6.5-and7.2
PROOF_SOURCE: external:Mil68#theorems6.5-and7.2
CONTRACT_ID: ext.milnor-bouquet
CONTRACT_VERSION: 1
SOURCE_HYPOTHESES: Isolated complex hypersurface critical point in r variables
SOURCE_QUANTIFIERS: universally over the stated class of germs or families
SOURCE_CONCLUSION: The Milnor fibre has the homotopy type of a bouquet of μ spheres of dimension r−1.
CONSTANT_SCOPE: one coherent normalization of the spectrum
FROZEN_FILE: -
FROZEN_DECL: -
FROZEN_ANCHOR_ID: -
FROZEN_ABI_SHA256: -
DEPS: -
ROUTES: -
ROUTE_FOR: -
TOPOLOGY_STATUS: REVIEWED
EXTRACTOR: orchestrator
REVIEWER: sol-topology-slices
LEAN_STATUS: EXTERNAL
LEAN_REF: -
LEAN_NOTE: -
NOTE: External input of a printed route only. It is outside the eight hypotheses of the conditional theorem.

NODE: variance
KIND: definition
TITLE: Spectral variance and bound
STATEMENT_SOURCE: sources/main.tex#variance@L37-L44
PROOF_SOURCE: sources/main.tex#variance@L37-L44
CONTRACT_ID: variance
CONTRACT_VERSION: 1
SOURCE_HYPOTHESES: The normalized spectrum is the multiset of spectral numbers of an isolated hypersurface germ
SOURCE_QUANTIFIERS: for a germ in r variables
SOURCE_CONCLUSION: The variance is the mean of (a−r/2)^2 over the spectrum, and the conjectured bound is width/12.
CONSTANT_SCOPE: reflection a ↦ r−a
FROZEN_FILE: -
FROZEN_DECL: -
FROZEN_ANCHOR_ID: -
FROZEN_ABI_SHA256: -
DEPS: -
ROUTES: -
ROUTE_FOR: -
TOPOLOGY_STATUS: REVIEWED
EXTRACTOR: orchestrator
REVIEWER: sol-topology-slices
LEAN_STATUS: NOT_STARTED
LEAN_REF: -
LEAN_NOTE: -
NOTE: -

NODE: cone.polynomial
KIND: definition
TITLE: The explicit polynomial and its septic cone
STATEMENT_SOURCE: sources/main.tex#cone.polynomial@L56-L69
PROOF_SOURCE: sources/main.tex#cone.polynomial@L56-L69
CONTRACT_ID: cone.polynomial
CONTRACT_VERSION: 1
SOURCE_HYPOTHESES: none
SOURCE_QUANTIFIERS: none
SOURCE_CONCLUSION: F is the displayed polynomial and H is its degree-seven part F−w^8.
CONSTANT_SCOPE: none
FROZEN_FILE: -
FROZEN_DECL: -
FROZEN_ANCHOR_ID: -
FROZEN_ABI_SHA256: -
DEPS: -
ROUTES: -
ROUTE_FOR: -
TOPOLOGY_STATUS: REVIEWED
EXTRACTOR: orchestrator
REVIEWER: sol-topology-slices
LEAN_STATUS: NOT_STARTED
LEAN_REF: -
LEAN_NOTE: -
NOTE: -

NODE: family.polynomial
KIND: definition
TITLE: The Yomdin perturbation family
STATEMENT_SOURCE: sources/main.tex#family.polynomial@L97-L97
PROOF_SOURCE: sources/main.tex#family.polynomial@L97-L97
CONTRACT_ID: family.polynomial
CONTRACT_VERSION: 1
SOURCE_HYPOTHESES: none
SOURCE_QUANTIFIERS: k≥1
SOURCE_CONCLUSION: F_k=H+w^(7+k) with F=F_1.
CONSTANT_SCOPE: the same H and fixed coordinates for every k
FROZEN_FILE: -
FROZEN_DECL: -
FROZEN_ANCHOR_ID: -
FROZEN_ABI_SHA256: -
DEPS: cone.polynomial
ROUTES: -
ROUTE_FOR: -
EDGE: cone.polynomial | sources/main.tex#manuscript@L97-L97 | Use the same fixed leading cone H.
TOPOLOGY_STATUS: REVIEWED
EXTRACTOR: orchestrator
REVIEWER: sol-topology-slices
LEAN_STATUS: NOT_STARTED
LEAN_REF: -
LEAN_NOTE: -
NOTE: -

NODE: cone.log-gradients
KIND: step
TITLE: Logarithmic gradient equations
STATEMENT_SOURCE: sources/main.tex#cone.log-gradients@L75-L79
PROOF_SOURCE: sources/main.tex#cone.log-gradients@L75-L79
CONTRACT_ID: cone.log-gradients
CONTRACT_VERSION: 1
SOURCE_HYPOTHESES: The four partial derivatives of H vanish
SOURCE_QUANTIFIERS: for a point over ℂ
SOURCE_CONCLUSION: At a critical point the vector of values of the five monomials lies in the kernel of the exponent matrix, spanned by (−1,4,1,−6,2).
CONSTANT_SCOPE: none
FROZEN_FILE: -
FROZEN_DECL: -
FROZEN_ANCHOR_ID: -
FROZEN_ABI_SHA256: -
DEPS: cone.polynomial
ROUTES: -
ROUTE_FOR: -
EDGE: cone.polynomial | sources/main.tex#manuscript@L76-L79 | The five columns are the exponents of H.
TOPOLOGY_STATUS: REVIEWED
EXTRACTOR: orchestrator
REVIEWER: sol-topology-slices
LEAN_STATUS: NOT_STARTED
LEAN_REF: -
LEAN_NOTE: -
NOTE: -

NODE: cone.monomial-relation
KIND: step
TITLE: The toric relation of the five monomials
STATEMENT_SOURCE: sources/main.tex#cone.monomial-relation@L79-L82
PROOF_SOURCE: sources/main.tex#cone.monomial-relation@L79-L82
CONTRACT_ID: cone.monomial-relation
CONTRACT_VERSION: 1
SOURCE_HYPOTHESES: none
SOURCE_QUANTIFIERS: none
SOURCE_CONCLUSION: The equation m₂⁴m₃m₅²=m₁m₄⁶ rules out every nonzero multiple of the kernel generator.
CONSTANT_SCOPE: none
FROZEN_FILE: -
FROZEN_DECL: -
FROZEN_ANCHOR_ID: -
FROZEN_ABI_SHA256: -
DEPS: cone.log-gradients
ROUTES: -
ROUTE_FOR: -
EDGE: cone.log-gradients | sources/main.tex#manuscript@L79-L82 | Substitute the kernel coordinates in the monomial relation.
TOPOLOGY_STATUS: REVIEWED
EXTRACTOR: orchestrator
REVIEWER: sol-topology-slices
LEAN_STATUS: NOT_STARTED
LEAN_REF: -
LEAN_NOTE: -
NOTE: -

NODE: cone.projective-point
KIND: claim
TITLE: Unique projective singular point
STATEMENT_SOURCE: sources/main.tex#cone.projective-point@L74-L83
PROOF_SOURCE: sources/main.tex#cone.projective-point@L74-L83
CONTRACT_ID: cone.projective-point
CONTRACT_VERSION: 1
SOURCE_HYPOTHESES: none
SOURCE_QUANTIFIERS: none
SOURCE_CONCLUSION: The only projective singular point is P=[0:0:0:1]. The affine critical locus is the w-axis.
CONSTANT_SCOPE: none
FROZEN_FILE: -
FROZEN_DECL: -
FROZEN_ANCHOR_ID: -
FROZEN_ABI_SHA256: -
DEPS: cone.monomial-relation
ROUTES: -
ROUTE_FOR: -
EDGE: cone.monomial-relation | sources/main.tex#manuscript@L81-L83 | The forced zero monomial values give x=y=0, and H_x then gives z=0.
TOPOLOGY_STATUS: REVIEWED
EXTRACTOR: orchestrator
REVIEWER: sol-topology-slices
LEAN_STATUS: NOT_STARTED
LEAN_REF: -
LEAN_NOTE: -
NOTE: The converse is by evaluation of all four derivatives. Homogeneity identifies singular projective points with nonzero common zeros of the gradient.

NODE: chart.principal
KIND: definition
TITLE: Transverse chart and weighted principal part
STATEMENT_SOURCE: sources/main.tex#chart.principal@L85-L94
PROOF_SOURCE: sources/main.tex#chart.principal@L85-L94
CONTRACT_ID: chart.principal
CONTRACT_VERSION: 1
SOURCE_HYPOTHESES: none
SOURCE_QUANTIFIERS: none
SOURCE_CONCLUSION: At w=1 the chart equation is g+x^7+y^7, where g=x³y+y⁵z+xz⁶ has weights (25,16,11) and degree 91.
CONSTANT_SCOPE: none
FROZEN_FILE: -
FROZEN_DECL: -
FROZEN_ANCHOR_ID: -
FROZEN_ABI_SHA256: -
DEPS: cone.polynomial, cone.projective-point
ROUTES: -
ROUTE_FOR: -
EDGE: cone.polynomial | sources/main.tex#manuscript@L85-L88 | Dehomogenize H in the specified chart.
EDGE: cone.projective-point | sources/main.tex#manuscript@L85-L88 | The unique singular point lies in that chart.
TOPOLOGY_STATUS: REVIEWED
EXTRACTOR: orchestrator
REVIEWER: sol-topology-slices
LEAN_STATUS: NOT_STARTED
LEAN_REF: -
LEAN_NOTE: -
NOTE: -

NODE: chart.isolated-principal
KIND: step
TITLE: Isolation of the weighted model
STATEMENT_SOURCE: sources/main.tex#chart.isolated-principal@L87-L91
PROOF_SOURCE: sources/main.tex#chart.isolated-principal@L87-L91
CONTRACT_ID: chart.isolated-principal
CONTRACT_VERSION: 1
SOURCE_HYPOTHESES: none
SOURCE_QUANTIFIERS: none
SOURCE_CONCLUSION: The gradient of g vanishes only at the origin.
CONSTANT_SCOPE: none
FROZEN_FILE: -
FROZEN_DECL: -
FROZEN_ANCHOR_ID: -
FROZEN_ABI_SHA256: -
DEPS: chart.principal
ROUTES: -
ROUTE_FOR: -
EDGE: chart.principal | sources/main.tex#manuscript@L87-L91 | The determinant of the exponent matrix and the partials on the coordinate planes use g's explicit monomials.
TOPOLOGY_STATUS: REVIEWED
EXTRACTOR: orchestrator
REVIEWER: sol-topology-slices
LEAN_STATUS: NOT_STARTED
LEAN_REF: -
LEAN_NOTE: -
NOTE: -

NODE: chart.higher-weights
KIND: step
TITLE: Strict weight of perturbing terms
STATEMENT_SOURCE: sources/main.tex#chart.higher-weights@L85-L92
PROOF_SOURCE: sources/main.tex#chart.higher-weights@L85-L92
CONTRACT_ID: chart.higher-weights
CONTRACT_VERSION: 1
SOURCE_HYPOTHESES: none
SOURCE_QUANTIFIERS: none
SOURCE_CONCLUSION: The degrees 175 and 112 of the added terms exceed 91.
CONSTANT_SCOPE: none
FROZEN_FILE: -
FROZEN_DECL: -
FROZEN_ANCHOR_ID: -
FROZEN_ABI_SHA256: -
DEPS: chart.principal
ROUTES: -
ROUTE_FOR: -
EDGE: chart.principal | sources/main.tex#manuscript@L85-L92 | Multiply the displayed x and y weights by seven.
TOPOLOGY_STATUS: REVIEWED
EXTRACTOR: orchestrator
REVIEWER: sol-topology-slices
LEAN_STATUS: NOT_STARTED
LEAN_REF: -
LEAN_NOTE: -
NOTE: -

NODE: chart.weighted-data
KIND: claim
TITLE: Weighted spectrum and Milnor number of g
STATEMENT_SOURCE: sources/main.tex#chart.weighted-data@L85-L94
PROOF_SOURCE: sources/main.tex#chart.weighted-data@L85-L94
CONTRACT_ID: chart.weighted-data
CONTRACT_VERSION: 1
SOURCE_HYPOTHESES: none
SOURCE_QUANTIFIERS: none
SOURCE_CONCLUSION: The weighted exponents of g have 90 entries, minimum 4/7 and maximum 17/7. In degree 91 their numerators are the indexed sums of weights with lengths (3,5,6).
CONSTANT_SCOPE: none
FROZEN_FILE: -
FROZEN_DECL: -
FROZEN_ANCHOR_ID: -
FROZEN_ABI_SHA256: -
DEPS: chart.principal, chart.isolated-principal, ext.weighted-spectrum, ext.spectrum-size
ROUTES: -
ROUTE_FOR: -
EDGE: chart.principal | sources/main.tex#manuscript@L87-L94 | The product and the minimum use the weight vector and degree.
EDGE: chart.isolated-principal | sources/main.tex#manuscript@L89-L94 | Isolation is needed for the weighted spectrum formula.
EDGE: ext.weighted-spectrum | sources/main.tex#manuscript@L92-L94 | Evaluate the weighted Jacobian formula, including its degree shift.
EDGE: ext.spectrum-size | sources/main.tex#manuscript@L92-L94 | Identify the spectrum cardinality with the Milnor number.
TOPOLOGY_STATUS: REVIEWED
EXTRACTOR: orchestrator
REVIEWER: sol-topology-slices
LEAN_STATUS: NOT_STARTED
LEAN_REF: -
LEAN_NOTE: -
NOTE: The shifted degree is described at sources/main.tex lines 145–149. Geometric factor lengths are obtained from the product for the author-selected calculation in docs/DEVIATIONS.md. The maximal weighted sum gives the upper endpoint used at lines 126–128.

NODE: chart.spectrum
KIND: application
TITLE: Spectrum and Milnor number of the dehomogenization
STATEMENT_SOURCE: sources/main.tex#chart.spectrum@L85-L94
PROOF_SOURCE: sources/main.tex#chart.spectrum@L85-L94
CONTRACT_ID: chart.spectrum
CONTRACT_VERSION: 1
SOURCE_HYPOTHESES: none
SOURCE_QUANTIFIERS: none
SOURCE_CONCLUSION: The isolated transverse chart has the spectrum and Milnor number of g.
CONSTANT_SCOPE: none
FROZEN_FILE: -
FROZEN_DECL: -
FROZEN_ANCHOR_ID: -
FROZEN_ABI_SHA256: -
DEPS: chart.isolated-principal, chart.higher-weights, ext.semiweighted, ext.mu-constant
ROUTES: -
ROUTE_FOR: -
EDGE: chart.isolated-principal | sources/main.tex#manuscript@L89-L92 | The principal part is isolated.
EDGE: chart.higher-weights | sources/main.tex#manuscript@L91-L92 | The higher-weight estimate applies throughout the linear pencil.
EDGE: ext.semiweighted | sources/main.tex#manuscript@L91-L92 | Each pencil member is isolated with the same Milnor number.
EDGE: ext.mu-constant | sources/main.tex#manuscript@L91-L92 | The resulting constant Milnor number allows spectrum constancy.
TOPOLOGY_STATUS: REVIEWED
EXTRACTOR: orchestrator
REVIEWER: sol-topology-slices
LEAN_STATUS: NOT_STARTED
LEAN_REF: -
LEAN_NOTE: -
NOTE: -

NODE: cone.reduced
KIND: step
TITLE: Reducedness of the leading cone
STATEMENT_SOURCE: sources/main.tex#cone.reduced@L74-L83
PROOF_SOURCE: sources/main.tex#cone.reduced@L74-L83
CONTRACT_ID: cone.reduced
CONTRACT_VERSION: 1
SOURCE_HYPOTHESES: none
SOURCE_QUANTIFIERS: none
SOURCE_CONCLUSION: A hypersurface with the proved isolated projective gradient locus has no repeated component.
CONSTANT_SCOPE: none
FROZEN_FILE: -
FROZEN_DECL: -
FROZEN_ANCHOR_ID: -
FROZEN_ABI_SHA256: -
DEPS: cone.projective-point
ROUTES: -
ROUTE_FOR: -
EDGE: cone.projective-point | sources/main.tex#manuscript@L75-L83 | A repeated homogeneous factor would force the gradient to vanish on its entire projective hypersurface.
TOPOLOGY_STATUS: REVIEWED
EXTRACTOR: orchestrator
REVIEWER: sol-topology-slices
LEAN_STATUS: NOT_STARTED
LEAN_REF: -
LEAN_NOTE: -
NOTE: This is the standard reducedness implication needed to apply the published Yomdin formula.

NODE: yomdin.admissibility
KIND: step
TITLE: Admissibility of the perturbation
STATEMENT_SOURCE: sources/main.tex#yomdin.admissibility@L97-L103
PROOF_SOURCE: sources/main.tex#yomdin.admissibility@L97-L103
CONTRACT_ID: yomdin.admissibility
CONTRACT_VERSION: 1
SOURCE_HYPOTHESES: none
SOURCE_QUANTIFIERS: none
SOURCE_CONCLUSION: The coordinate w and the paper's interpolating forms do not vanish at P.
CONSTANT_SCOPE: none
FROZEN_FILE: -
FROZEN_DECL: -
FROZEN_ANCHOR_ID: -
FROZEN_ABI_SHA256: -
DEPS: cone.projective-point, cone.reduced
ROUTES: -
ROUTE_FOR: -
EDGE: cone.projective-point | sources/main.tex#manuscript@L98-L101 | There is one projective point to check.
EDGE: cone.reduced | sources/main.tex#manuscript@L97-L101 | The leading cone satisfies the reducedness condition of the Yomdin theorem.
TOPOLOGY_STATUS: REVIEWED
EXTRACTOR: orchestrator
REVIEWER: sol-topology-slices
LEAN_STATUS: NOT_STARTED
LEAN_REF: -
LEAN_NOTE: -
NOTE: -

NODE: family.milnor
KIND: application
TITLE: Isolation and Milnor numbers of the family
STATEMENT_SOURCE: sources/main.tex#family.milnor@L97-L103
PROOF_SOURCE: sources/main.tex#family.milnor@L97-L103
CONTRACT_ID: family.milnor
CONTRACT_VERSION: 1
SOURCE_HYPOTHESES: none
SOURCE_QUANTIFIERS: for every integer k≥1
SOURCE_CONCLUSION: Each F_k is isolated and μ_k=1296+90k.
CONSTANT_SCOPE: fixed degree seven and one singular point
FROZEN_FILE: -
FROZEN_DECL: -
FROZEN_ANCHOR_ID: -
FROZEN_ABI_SHA256: -
DEPS: family.polynomial, yomdin.admissibility, chart.spectrum, chart.weighted-data, ext.yomdin-milnor
ROUTES: -
ROUTE_FOR: -
EDGE: family.polynomial | sources/main.tex#manuscript@L97-L101 | Use the fixed degree-seven family and perturbation degree.
EDGE: yomdin.admissibility | sources/main.tex#manuscript@L99-L102 | The higher term is nonzero at P.
EDGE: chart.spectrum | sources/main.tex#manuscript@L100-L101 | Use the transverse chart Milnor number.
EDGE: chart.weighted-data | sources/main.tex#manuscript@L100-L101 | The transverse number is 90.
EDGE: ext.yomdin-milnor | sources/main.tex#manuscript@L100-L102 | Apply the homogeneous Yomdin formula in four variables.
TOPOLOGY_STATUS: REVIEWED
EXTRACTOR: orchestrator
REVIEWER: sol-topology-slices
LEAN_STATUS: NOT_STARTED
LEAN_REF: -
LEAN_NOTE: -
NOTE: -

NODE: eq:packet
KIND: definition
TITLE: Spectral packet
STATEMENT_SOURCE: sources/main.tex#eq:packet@L105-L115
PROOF_SOURCE: sources/main.tex#eq:packet@L105-L115
CONTRACT_ID: eq:packet
CONTRACT_VERSION: 1
SOURCE_HYPOTHESES: none
SOURCE_QUANTIFIERS: for each spectral occurrence a and positive integer q
SOURCE_CONCLUSION: L_q(a) consists of a+(j+β)/q for 0≤j<q, with β=1−{7a} in (0,1].
CONSTANT_SCOPE: β depends only on a
FROZEN_FILE: -
FROZEN_DECL: -
FROZEN_ANCHOR_ID: -
FROZEN_ABI_SHA256: -
DEPS: -
ROUTES: -
ROUTE_FOR: -
TOPOLOGY_STATUS: REVIEWED
EXTRACTOR: orchestrator
REVIEWER: sol-topology-slices
LEAN_STATUS: NOT_STARTED
LEAN_REF: -
LEAN_NOTE: -
NOTE: -

NODE: fermat.spectrum
KIND: claim
TITLE: Fermat-septic baseline
STATEMENT_SOURCE: sources/main.tex#fermat.spectrum@L105-L117
PROOF_SOURCE: sources/main.tex#fermat.spectrum@L105-L117
CONTRACT_ID: fermat.spectrum
CONTRACT_VERSION: 1
SOURCE_HYPOTHESES: none
SOURCE_QUANTIFIERS: none
SOURCE_CONCLUSION: The baseline consists of sums of four indices from 1 through 6, divided by seven, with multiplicity and endpoints 4/7 and 24/7.
CONSTANT_SCOPE: none
FROZEN_FILE: -
FROZEN_DECL: -
FROZEN_ANCHOR_ID: -
FROZEN_ABI_SHA256: -
DEPS: ext.weighted-spectrum, ext.spectrum-size
ROUTES: -
ROUTE_FOR: -
EDGE: ext.weighted-spectrum | sources/main.tex#manuscript@L105-L107 | Use four equal weights and degree seven.
EDGE: ext.spectrum-size | sources/main.tex#manuscript@L105-L107 | Its 1296 entries give the Milnor number for the variance formula.
TOPOLOGY_STATUS: REVIEWED
EXTRACTOR: orchestrator
REVIEWER: sol-topology-slices
LEAN_STATUS: NOT_STARTED
LEAN_REF: -
LEAN_NOTE: -
NOTE: The comparison spectrum and its least exponent are invoked in the manuscript. The explicit list follows from the weighted spectrum specialization.

NODE: family.packet-replacement
KIND: claim
TITLE: The packet replacement identity
STATEMENT_SOURCE: sources/main.tex#family.packet-replacement@L105-L115
PROOF_SOURCE: sources/main.tex#family.packet-replacement@L105-L115
CONTRACT_ID: family.packet-replacement
CONTRACT_VERSION: 1
SOURCE_HYPOTHESES: none
SOURCE_QUANTIFIERS: for k≥1 and all spectral occurrences of the transverse chart
SOURCE_CONCLUSION: Add the L_7 packets to Sp(F_k) to obtain the Fermat spectrum plus the L_(7+k) packets, with multiplicities.
CONSTANT_SCOPE: none
FROZEN_FILE: -
FROZEN_DECL: -
FROZEN_ANCHOR_ID: -
FROZEN_ABI_SHA256: -
DEPS: chart.spectrum, eq:packet, fermat.spectrum
ROUTES: route.yomdin-published, route.yomdin-generic
ROUTE_FOR: -
EDGE: chart.spectrum | sources/main.tex#manuscript@L105-L107 | Use g for the spectrum of the transverse chart.
EDGE: eq:packet | sources/main.tex#manuscript@L108-L115 | Use the explicit progressions.
EDGE: fermat.spectrum | sources/main.tex#manuscript@L105-L107 | The old sum starts with the Fermat spectrum.
EDGE: route.yomdin-published | sources/main.tex#manuscript@L97-L115 | Apply the published admissible-Yomdin formula.
EDGE: route.yomdin-generic | sources/main.tex#manuscript@L97-L103 | The manuscript applies the generic formula and then deforms to w.
TOPOLOGY_STATUS: REVIEWED
EXTRACTOR: orchestrator
REVIEWER: sol-topology-slices
LEAN_STATUS: NOT_STARTED
LEAN_REF: -
LEAN_NOTE: -
NOTE: -

NODE: route.yomdin-published
KIND: route
TITLE: Published formula for admissible Yomdin germs
STATEMENT_SOURCE: sources/main.tex#route.yomdin-published@L97-L115
PROOF_SOURCE: sources/main.tex#route.yomdin-published@L97-L115
CONTRACT_ID: route.yomdin-published
CONTRACT_VERSION: 1
SOURCE_HYPOTHESES: none
SOURCE_QUANTIFIERS: none
SOURCE_CONCLUSION: Use the published Yomdin formula at the coordinate w.
CONSTANT_SCOPE: none
FROZEN_FILE: -
FROZEN_DECL: -
FROZEN_ANCHOR_ID: -
FROZEN_ABI_SHA256: -
DEPS: ext.yomdin-spectrum, yomdin.admissibility, family.milnor
ROUTES: -
ROUTE_FOR: family.packet-replacement
EDGE: ext.yomdin-spectrum | sources/main.tex#manuscript@L102-L115 | The admissible formula gives exactly the displayed packets.
EDGE: yomdin.admissibility | sources/main.tex#manuscript@L98-L103 | The coordinate choice meets the condition.
EDGE: family.milnor | sources/main.tex#manuscript@L100-L105 | The perturbed spectrum is for an isolated germ.
TOPOLOGY_STATUS: REVIEWED
EXTRACTOR: orchestrator
REVIEWER: sol-topology-slices
LEAN_STATUS: NOT_STARTED
LEAN_REF: -
LEAN_NOTE: -
NOTE: This is the input of the approved conditional declaration.

NODE: route.yomdin-generic
KIND: route
TITLE: Transfer from the generic linear form
STATEMENT_SOURCE: sources/main.tex#route.yomdin-generic@L97-L104
PROOF_SOURCE: sources/main.tex#route.yomdin-generic@L97-L104
CONTRACT_ID: route.yomdin-generic
CONTRACT_VERSION: 1
SOURCE_HYPOTHESES: none
SOURCE_QUANTIFIERS: none
SOURCE_CONCLUSION: Normalize the generic form at P, show the interpolating family is μ-constant, and transfer its spectrum to w.
CONSTANT_SCOPE: none
FROZEN_FILE: -
FROZEN_DECL: -
FROZEN_ANCHOR_ID: -
FROZEN_ABI_SHA256: -
DEPS: ext.saito-generic, ext.homogeneous-threshold, ext.steenbrink-cone, yomdin.admissibility, ext.yomdin-milnor, ext.mu-constant, chart.spectrum
ROUTES: -
ROUTE_FOR: family.packet-replacement
EDGE: ext.saito-generic | sources/main.tex#manuscript@L97-L99 | Start with a sufficiently general linear form.
EDGE: ext.homogeneous-threshold | sources/main.tex#manuscript@L97-L100 | The homogeneous threshold makes all k≥1 admissible for Saito’s formula.
EDGE: ext.steenbrink-cone | sources/main.tex#manuscript@L97-L105 | Replace the cone spectrum by its Fermat baseline and old packets.
EDGE: yomdin.admissibility | sources/main.tex#manuscript@L98-L101 | The normalized affine interpolation stays admissible.
EDGE: ext.yomdin-milnor | sources/main.tex#manuscript@L100-L101 | Apply the μ formula at each parameter.
EDGE: ext.mu-constant | sources/main.tex#manuscript@L101-L103 | Transport the spectrum to w.
EDGE: chart.spectrum | sources/main.tex#manuscript@L97-L102 | The chart and its Milnor number are unchanged as the leading cone is fixed.
TOPOLOGY_STATUS: REVIEWED
EXTRACTOR: orchestrator
REVIEWER: sol-topology-slices
LEAN_STATUS: NOT_STARTED
LEAN_REF: -
LEAN_NOTE: -
NOTE: The manuscript uses the stated μ-constant interpolation. The selected route instead invokes the published admissible formula.

NODE: family.least
KIND: step
TITLE: Survival of the least exponent
STATEMENT_SOURCE: sources/main.tex#family.least@L113-L117
PROOF_SOURCE: sources/main.tex#family.least@L113-L117
CONTRACT_ID: family.least
CONTRACT_VERSION: 1
SOURCE_HYPOTHESES: none
SOURCE_QUANTIFIERS: none
SOURCE_CONCLUSION: The least Fermat exponent 4/7 survives all packet replacements.
CONSTANT_SCOPE: none
FROZEN_FILE: -
FROZEN_DECL: -
FROZEN_ANCHOR_ID: -
FROZEN_ABI_SHA256: -
DEPS: family.packet-replacement, eq:packet, chart.weighted-data, chart.spectrum, fermat.spectrum
ROUTES: -
ROUTE_FOR: -
EDGE: family.packet-replacement | sources/main.tex#manuscript@L113-L116 | Use the multiset identity.
EDGE: eq:packet | sources/main.tex#manuscript@L113-L116 | Both progressions start strictly above a since β>0.
EDGE: chart.weighted-data | sources/main.tex#manuscript@L115-L116 | The transverse exponents are at least 4/7.
EDGE: chart.spectrum | sources/main.tex#manuscript@L105-L107 | The bound applies to the chart exponents.
EDGE: fermat.spectrum | sources/main.tex#manuscript@L115-L116 | No Fermat exponent lies below 4/7.
TOPOLOGY_STATUS: REVIEWED
EXTRACTOR: orchestrator
REVIEWER: sol-topology-slices
LEAN_STATUS: NOT_STARTED
LEAN_REF: -
LEAN_NOTE: -
NOTE: -

NODE: family.greatest
KIND: step
TITLE: Upper endpoint and spectral width
STATEMENT_SOURCE: sources/main.tex#family.greatest@L116-L117
PROOF_SOURCE: sources/main.tex#family.greatest@L116-L117
CONTRACT_ID: family.greatest
CONTRACT_VERSION: 1
SOURCE_HYPOTHESES: none
SOURCE_QUANTIFIERS: none
SOURCE_CONCLUSION: The upper endpoint is 24/7 and W=20/7.
CONSTANT_SCOPE: none
FROZEN_FILE: -
FROZEN_DECL: -
FROZEN_ANCHOR_ID: -
FROZEN_ABI_SHA256: -
DEPS: family.least, ext.symmetry, family.milnor
ROUTES: -
ROUTE_FOR: -
EDGE: family.least | sources/main.tex#manuscript@L116-L117 | Reflect the actual least element.
EDGE: ext.symmetry | sources/main.tex#manuscript@L116-L117 | Use four-variable spectral symmetry.
EDGE: family.milnor | sources/main.tex#manuscript@L116-L117 | The needed isolation comes from the Yomdin application.
TOPOLOGY_STATUS: REVIEWED
EXTRACTOR: orchestrator
REVIEWER: sol-topology-slices
LEAN_STATUS: NOT_STARTED
LEAN_REF: -
LEAN_NOTE: -
NOTE: -

NODE: bernoulli
KIND: definition
TITLE: Second Bernoulli polynomial
STATEMENT_SOURCE: sources/main.tex#bernoulli@L119-L124
PROOF_SOURCE: sources/main.tex#bernoulli@L119-L124
CONTRACT_ID: bernoulli
CONTRACT_VERSION: 1
SOURCE_HYPOTHESES: none
SOURCE_QUANTIFIERS: none
SOURCE_CONCLUSION: B₂(u)=u²−u+1/6.
CONSTANT_SCOPE: none
FROZEN_FILE: -
FROZEN_DECL: -
FROZEN_ANCHOR_ID: -
FROZEN_ABI_SHA256: -
DEPS: -
ROUTES: -
ROUTE_FOR: -
TOPOLOGY_STATUS: REVIEWED
EXTRACTOR: orchestrator
REVIEWER: sol-topology-slices
LEAN_STATUS: NOT_STARTED
LEAN_REF: -
LEAN_NOTE: -
NOTE: -

NODE: packet.difference
KIND: step
TITLE: Second moment of an arithmetic progression
STATEMENT_SOURCE: sources/main.tex#packet.difference@L119-L125
PROOF_SOURCE: sources/main.tex#packet.difference@L119-L125
CONTRACT_ID: packet.difference
CONTRACT_VERSION: 1
SOURCE_HYPOTHESES: none
SOURCE_QUANTIFIERS: for k≥1 and every transverse spectral occurrence a
SOURCE_CONCLUSION: The difference is k((a−3/2)^2+1/12)−k B₂({7a})/[7(7+k)].
CONSTANT_SCOPE: none
FROZEN_FILE: -
FROZEN_DECL: -
FROZEN_ANCHOR_ID: -
FROZEN_ABI_SHA256: -
DEPS: eq:packet, bernoulli
ROUTES: -
ROUTE_FOR: -
EDGE: eq:packet | sources/main.tex#manuscript@L119-L125 | Sum the affine progression with multiplicity.
EDGE: bernoulli | sources/main.tex#manuscript@L119-L125 | Its quadratic cross term is B₂ of the phase.
TOPOLOGY_STATUS: REVIEWED
EXTRACTOR: orchestrator
REVIEWER: sol-topology-slices
LEAN_STATUS: NOT_STARTED
LEAN_REF: -
LEAN_NOTE: -
NOTE: -

NODE: weighted.moments
KIND: step
TITLE: Cancellation of weighted homogeneous moments
STATEMENT_SOURCE: sources/main.tex#weighted.moments@L126-L131
PROOF_SOURCE: sources/main.tex#weighted.moments@L126-L131
CONTRACT_ID: weighted.moments
CONTRACT_VERSION: 1
SOURCE_HYPOTHESES: none
SOURCE_QUANTIFIERS: none
SOURCE_CONCLUSION: The Fermat variance is W/12 and the weighted transverse variance is (W−1)/12. The sum of (a−3/2)^2+1/12 equals 90 W/12.
CONSTANT_SCOPE: none
FROZEN_FILE: -
FROZEN_DECL: -
FROZEN_ANCHOR_ID: -
FROZEN_ABI_SHA256: -
DEPS: ext.hertling, fermat.spectrum, chart.weighted-data
ROUTES: -
ROUTE_FOR: -
EDGE: ext.hertling | sources/main.tex#manuscript@L126-L128 | Apply equality to both weighted homogeneous spectra.
EDGE: fermat.spectrum | sources/main.tex#manuscript@L126-L128 | The baseline endpoints give W.
EDGE: chart.weighted-data | sources/main.tex#manuscript@L126-L128 | The transverse endpoints and cardinal give W−1 and 90.
TOPOLOGY_STATUS: REVIEWED
EXTRACTOR: orchestrator
REVIEWER: sol-topology-slices
LEAN_STATUS: NOT_STARTED
LEAN_REF: -
LEAN_NOTE: -
NOTE: -

NODE: eq:excess
KIND: display
TITLE: Total second-moment excess
STATEMENT_SOURCE: sources/main.tex#eq:excess@L129-L133
PROOF_SOURCE: sources/main.tex#eq:excess@L129-L133
CONTRACT_ID: eq:excess
CONTRACT_VERSION: 1
SOURCE_HYPOTHESES: none
SOURCE_QUANTIFIERS: none
SOURCE_CONCLUSION: μ_k(Var(F_k)−W/12)=−k/(7(7+k)) times the transverse Bernoulli sum.
CONSTANT_SCOPE: none
FROZEN_FILE: -
FROZEN_DECL: -
FROZEN_ANCHOR_ID: -
FROZEN_ABI_SHA256: -
DEPS: variance, family.packet-replacement, packet.difference, weighted.moments, family.milnor, family.greatest, chart.spectrum
ROUTES: -
ROUTE_FOR: -
EDGE: variance | sources/main.tex#manuscript@L129-L132 | Divide the squared-deviation sum by μ_k.
EDGE: family.packet-replacement | sources/main.tex#manuscript@L129-L132 | Sum the multiplicity-preserving replacement.
EDGE: packet.difference | sources/main.tex#manuscript@L129-L132 | Substitute the difference for each occurrence.
EDGE: weighted.moments | sources/main.tex#manuscript@L126-L131 | Cancel the term linear in the number of added entries.
EDGE: family.milnor | sources/main.tex#manuscript@L129-L132 | Use μ_k=1296+90k.
EDGE: family.greatest | sources/main.tex#manuscript@L129-L132 | The baseline width is the actual family width.
EDGE: chart.spectrum | sources/main.tex#manuscript@L119-L131 | The transverse inputs are those of g.
TOPOLOGY_STATUS: REVIEWED
EXTRACTOR: orchestrator
REVIEWER: sol-topology-slices
LEAN_STATUS: NOT_STARTED
LEAN_REF: -
LEAN_NOTE: -
NOTE: -

NODE: transverse.weighted-action
KIND: step
TITLE: Weighted monodromy on the model fibre
STATEMENT_SOURCE: sources/main.tex#transverse.weighted-action@L135-L150
PROOF_SOURCE: sources/main.tex#transverse.weighted-action@L135-L150
CONTRACT_ID: transverse.weighted-action
CONTRACT_VERSION: 1
SOURCE_HYPOTHESES: none
SOURCE_QUANTIFIERS: none
SOURCE_CONCLUSION: Weighted phase rotation realizes monodromy T, with order 91 for the specified weights.
CONSTANT_SCOPE: none
FROZEN_FILE: -
FROZEN_DECL: -
FROZEN_ANCHOR_ID: -
FROZEN_ABI_SHA256: -
DEPS: chart.principal
ROUTES: -
ROUTE_FOR: -
EDGE: chart.principal | sources/main.tex#manuscript@L138-L149 | The weighted degree and weights determine the diagonal transport.
TOPOLOGY_STATUS: REVIEWED
EXTRACTOR: orchestrator
REVIEWER: sol-topology-slices
LEAN_STATUS: NOT_STARTED
LEAN_REF: -
LEAN_NOTE: -
NOTE: SOURCE_GAP: The manuscript invokes the weighted transport. On the model it follows by multiplying each coordinate by exp(2πi times its weight times the path parameter divided by 91), which preserves the ball and rotates g by the base phase.

NODE: transverse.monodromy
KIND: step
TITLE: Order thirteen from the transverse monodromy
STATEMENT_SOURCE: sources/main.tex#transverse.monodromy@L135-L143
PROOF_SOURCE: sources/main.tex#transverse.monodromy@L135-L143
CONTRACT_ID: transverse.monodromy
CONTRACT_VERSION: 1
SOURCE_HYPOTHESES: none
SOURCE_QUANTIFIERS: none
SOURCE_CONCLUSION: One turn around the singular line acts by T^(−7), giving an order-13 subgroup. Inversion preserves B₂ on phases.
CONSTANT_SCOPE: none
FROZEN_FILE: -
FROZEN_DECL: -
FROZEN_ANCHOR_ID: -
FROZEN_ABI_SHA256: -
DEPS: cone.polynomial, transverse.weighted-action, bernoulli
ROUTES: -
ROUTE_FOR: -
EDGE: cone.polynomial | sources/main.tex#manuscript@L135-L143 | Homogeneity of H has degree seven.
EDGE: transverse.weighted-action | sources/main.tex#manuscript@L138-L141 | Use the order of the weighted diagonal monodromy.
EDGE: bernoulli | sources/main.tex#manuscript@L142-L143 | Use B₂(1−u)=B₂(u).
TOPOLOGY_STATUS: REVIEWED
EXTRACTOR: orchestrator
REVIEWER: sol-topology-slices
LEAN_STATUS: NOT_STARTED
LEAN_REF: -
LEAN_NOTE: -
NOTE: -

NODE: transverse.phase
KIND: step
TITLE: Spectral residue of a weighted degree
STATEMENT_SOURCE: sources/main.tex#transverse.phase@L145-L150
PROOF_SOURCE: sources/main.tex#transverse.phase@L145-L150
CONTRACT_ID: transverse.phase
CONTRACT_VERSION: 1
SOURCE_HYPOTHESES: none
SOURCE_QUANTIFIERS: none
SOURCE_CONCLUSION: A weighted numerator d contributes the numeric phase {d/13}={7a}.
CONSTANT_SCOPE: none
FROZEN_FILE: -
FROZEN_DECL: -
FROZEN_ANCHOR_ID: -
FROZEN_ABI_SHA256: -
DEPS: chart.weighted-data
ROUTES: -
ROUTE_FOR: -
EDGE: chart.weighted-data | sources/main.tex#manuscript@L145-L150 | The weighted Jacobian formula has exponents d/91.
TOPOLOGY_STATUS: REVIEWED
EXTRACTOR: orchestrator
REVIEWER: sol-topology-slices
LEAN_STATUS: NOT_STARTED
LEAN_REF: -
LEAN_NOTE: -
NOTE: The numeric reduction d/91 ↦ d mod 13 is shared by both routes.

NODE: transverse.free-action
KIND: step
TITLE: Free action of the monodromy subgroup
STATEMENT_SOURCE: sources/main.tex#transverse.free-action@L145-L154
PROOF_SOURCE: sources/main.tex#transverse.free-action@L145-L154
CONTRACT_ID: transverse.free-action
CONTRACT_VERSION: 1
SOURCE_HYPOTHESES: none
SOURCE_QUANTIFIERS: none
SOURCE_CONCLUSION: The order-13 group acts freely on M.
CONSTANT_SCOPE: none
FROZEN_FILE: -
FROZEN_DECL: -
FROZEN_ANCHOR_ID: -
FROZEN_ABI_SHA256: -
DEPS: transverse.monodromy, chart.principal
ROUTES: -
ROUTE_FOR: -
EDGE: transverse.monodromy | sources/main.tex#manuscript@L145-L153 | Use the order-13 subgroup of weighted monodromy.
EDGE: chart.principal | sources/main.tex#manuscript@L145-L153 | All three weights are coprime to thirteen and the origin is off the fibre.
TOPOLOGY_STATUS: REVIEWED
EXTRACTOR: orchestrator
REVIEWER: sol-topology-slices
LEAN_STATUS: NOT_STARTED
LEAN_REF: -
LEAN_NOTE: -
NOTE: -

NODE: transverse.fiber-euler
KIND: step
TITLE: Euler characteristics of the fibre and quotient
STATEMENT_SOURCE: sources/main.tex#transverse.fiber-euler@L152-L155
PROOF_SOURCE: sources/main.tex#transverse.fiber-euler@L152-L155
CONTRACT_ID: transverse.fiber-euler
CONTRACT_VERSION: 1
SOURCE_HYPOTHESES: none
SOURCE_QUANTIFIERS: none
SOURCE_CONCLUSION: The Milnor fibre has χ=91 and its free quotient has χ=7.
CONSTANT_SCOPE: none
FROZEN_FILE: -
FROZEN_DECL: -
FROZEN_ANCHOR_ID: -
FROZEN_ABI_SHA256: -
DEPS: ext.milnor-bouquet, chart.isolated-principal, chart.weighted-data, transverse.free-action
ROUTES: -
ROUTE_FOR: -
EDGE: ext.milnor-bouquet | sources/main.tex#manuscript@L152-L154 | A bouquet of ninety two-spheres has χ=91.
EDGE: chart.isolated-principal | sources/main.tex#manuscript@L152-L154 | Apply the bouquet theorem to the isolated transverse model.
EDGE: chart.weighted-data | sources/main.tex#manuscript@L152-L154 | Its Milnor number gives the sphere count.
EDGE: transverse.free-action | sources/main.tex#manuscript@L152-L154 | Divide the Euler characteristic by the cover degree.
TOPOLOGY_STATUS: REVIEWED
EXTRACTOR: orchestrator
REVIEWER: sol-topology-slices
LEAN_STATUS: NOT_STARTED
LEAN_REF: -
LEAN_NOTE: -
NOTE: -

NODE: transverse.euler-characters
KIND: step
TITLE: Equivariant Euler characteristic and constants
STATEMENT_SOURCE: sources/main.tex#transverse.euler-characters@L156-L165
PROOF_SOURCE: sources/main.tex#transverse.euler-characters@L156-L165
CONTRACT_ID: transverse.euler-characters
CONTRACT_VERSION: 1
SOURCE_HYPOTHESES: none
SOURCE_QUANTIFIERS: none
SOURCE_CONCLUSION: H⁰⊕H² consists of seven regular representations, and removing the constant H⁰ line leaves six trivial characters and seven of each nontrivial character.
CONSTANT_SCOPE: none
FROZEN_FILE: -
FROZEN_DECL: -
FROZEN_ANCHOR_ID: -
FROZEN_ABI_SHA256: -
DEPS: transverse.fiber-euler, transverse.free-action, ext.milnor-bouquet
ROUTES: -
ROUTE_FOR: -
EDGE: transverse.fiber-euler | sources/main.tex#manuscript@L156-L161 | The quotient Euler number supplies the regular-representation coefficient.
EDGE: transverse.free-action | sources/main.tex#manuscript@L156-L161 | Cells lift in free regular orbits.
EDGE: ext.milnor-bouquet | sources/main.tex#manuscript@L156-L158 | Cohomology is concentrated in even degrees.
TOPOLOGY_STATUS: REVIEWED
EXTRACTOR: orchestrator
REVIEWER: sol-topology-slices
LEAN_STATUS: NOT_STARTED
LEAN_REF: -
LEAN_NOTE: -
NOTE: -

NODE: transverse.residues
KIND: claim
TITLE: Residue multiplicities
STATEMENT_SOURCE: sources/main.tex#transverse.residues@L145-L170
PROOF_SOURCE: sources/main.tex#transverse.residues@L145-L170
CONTRACT_ID: transverse.residues
CONTRACT_VERSION: 1
SOURCE_HYPOTHESES: none
SOURCE_QUANTIFIERS: none
SOURCE_CONCLUSION: Modulo thirteen the degree residues of g occur six times at zero and seven times at every nonzero residue.
CONSTANT_SCOPE: none
FROZEN_FILE: -
FROZEN_DECL: -
FROZEN_ANCHOR_ID: -
FROZEN_ABI_SHA256: -
DEPS: transverse.phase
ROUTES: route.milnor-fibre, route.direct-residues
ROUTE_FOR: -
EDGE: transverse.phase | sources/main.tex#manuscript@L145-L150 | Identify which residue index each spectral occurrence contributes.
EDGE: route.milnor-fibre | sources/main.tex#manuscript@L152-L165 | Count the character multiplicities via the fibre.
EDGE: route.direct-residues | docs/DEVIATIONS.md#residue-method@L5-L5 | Use the approved finite calculation on weighted degrees.
TOPOLOGY_STATUS: REVIEWED
EXTRACTOR: orchestrator
REVIEWER: sol-topology-slices
LEAN_STATUS: NOT_STARTED
LEAN_REF: -
LEAN_NOTE: -
NOTE: -

NODE: route.milnor-fibre
KIND: route
TITLE: Milnor-fibre route to the residue counts
STATEMENT_SOURCE: sources/main.tex#route.milnor-fibre@L145-L165
PROOF_SOURCE: sources/main.tex#route.milnor-fibre@L145-L165
CONTRACT_ID: route.milnor-fibre
CONTRACT_VERSION: 1
SOURCE_HYPOTHESES: none
SOURCE_QUANTIFIERS: none
SOURCE_CONCLUSION: Connect the residue of a to the action on its weighted differential form and count using the quotient.
CONSTANT_SCOPE: none
FROZEN_FILE: -
FROZEN_DECL: -
FROZEN_ANCHOR_ID: -
FROZEN_ABI_SHA256: -
DEPS: transverse.monodromy, transverse.phase, transverse.euler-characters
ROUTES: -
ROUTE_FOR: transverse.residues
EDGE: transverse.monodromy | sources/main.tex#manuscript@L145-L150 | Use the generator of the order-13 action.
EDGE: transverse.phase | sources/main.tex#manuscript@L145-L150 | Identify the representation character with the phase.
EDGE: transverse.euler-characters | sources/main.tex#manuscript@L156-L165 | Read the multiplicity in the reduced cohomology.
TOPOLOGY_STATUS: REVIEWED
EXTRACTOR: orchestrator
REVIEWER: sol-topology-slices
LEAN_STATUS: NOT_STARTED
LEAN_REF: -
LEAN_NOTE: -
NOTE: -

NODE: route.direct-residues
KIND: route
TITLE: Direct weighted Jacobian residue computation
STATEMENT_SOURCE: docs/DEVIATIONS.md#residue-method@L5-L5
PROOF_SOURCE: docs/DEVIATIONS.md#residue-method@L5-L5
CONTRACT_ID: route.direct-residues
CONTRACT_VERSION: 1
SOURCE_HYPOTHESES: none
SOURCE_QUANTIFIERS: none
SOURCE_CONCLUSION: Compute the residues of the 90 weighted exponents and compare with seven copies of the regular set after adjoining zero.
CONSTANT_SCOPE: none
FROZEN_FILE: -
FROZEN_DECL: -
FROZEN_ANCHOR_ID: -
FROZEN_ABI_SHA256: -
DEPS: chart.weighted-data, transverse.phase
ROUTES: -
ROUTE_FOR: transverse.residues
EDGE: chart.weighted-data | sources/main.tex#manuscript@L145-L150 | Use the weighted degree numerators with multiplicity.
EDGE: transverse.phase | sources/main.tex#manuscript@L145-L150 | Reduce the numerator modulo thirteen.
TOPOLOGY_STATUS: REVIEWED
EXTRACTOR: orchestrator
REVIEWER: sol-topology-slices
LEAN_STATUS: NOT_STARTED
LEAN_REF: -
LEAN_NOTE: -
NOTE: Author-selected alternative for the conditional proof.

NODE: transverse.bernoulli
KIND: step
TITLE: Transverse Bernoulli sum
STATEMENT_SOURCE: sources/main.tex#transverse.bernoulli@L167-L172
PROOF_SOURCE: sources/main.tex#transverse.bernoulli@L167-L172
CONTRACT_ID: transverse.bernoulli
CONTRACT_VERSION: 1
SOURCE_HYPOTHESES: none
SOURCE_QUANTIFIERS: none
SOURCE_CONCLUSION: A complete set of residues contributes 1/78, and seven sets with the zero term removed contribute −1/13.
CONSTANT_SCOPE: none
FROZEN_FILE: -
FROZEN_DECL: -
FROZEN_ANCHOR_ID: -
FROZEN_ABI_SHA256: -
DEPS: transverse.residues, bernoulli
ROUTES: -
ROUTE_FOR: -
EDGE: transverse.residues | sources/main.tex#manuscript@L167-L170 | Weight each residue by its multiplicity.
EDGE: bernoulli | sources/main.tex#manuscript@L167-L170 | Substitute the polynomial and sum the rational values.
TOPOLOGY_STATUS: REVIEWED
EXTRACTOR: orchestrator
REVIEWER: sol-topology-slices
LEAN_STATUS: NOT_STARTED
LEAN_REF: -
LEAN_NOTE: -
NOTE: -

NODE: result.main
KIND: theorem
TITLE: The first counterexample
STATEMENT_SOURCE: sources/main.tex#result.main@L56-L66
PROOF_SOURCE: sources/main.tex#main-proof@L74-L173
CONTRACT_ID: result.main
CONTRACT_VERSION: 1
SOURCE_HYPOTHESES: none
SOURCE_QUANTIFIERS: none
SOURCE_CONCLUSION: F has an isolated critical point, Milnor number 1386, endpoints 4/7 and 24/7, and variance 5/21+1/1009008.
CONSTANT_SCOPE: none
FROZEN_FILE: -
FROZEN_DECL: -
FROZEN_ANCHOR_ID: -
FROZEN_ABI_SHA256: -
DEPS: family.polynomial, family.milnor, family.least, family.greatest, eq:excess, transverse.bernoulli
ROUTES: -
ROUTE_FOR: -
EDGE: family.polynomial | sources/main.tex#manuscript@L170-L172 | Take k=1 for F.
EDGE: family.milnor | sources/main.tex#manuscript@L170-L172 | The first Milnor number is 1386.
EDGE: family.least | sources/main.tex#manuscript@L115-L117 | Identify the lower endpoint.
EDGE: family.greatest | sources/main.tex#manuscript@L115-L117 | Identify the upper endpoint.
EDGE: eq:excess | sources/main.tex#manuscript@L170-L172 | The excess in total second moment is 1/728.
EDGE: transverse.bernoulli | sources/main.tex#manuscript@L169-L172 | Insert −1/13 and divide by 1386.
TOPOLOGY_STATUS: REVIEWED
EXTRACTOR: orchestrator
REVIEWER: sol-topology-slices
LEAN_STATUS: NOT_STARTED
LEAN_REF: -
LEAN_NOTE: -
NOTE: -

NODE: result.family
KIND: corollary
TITLE: The full Yomdin family
STATEMENT_SOURCE: sources/main.tex#result.family@L175-L181
PROOF_SOURCE: sources/main.tex#family-proof@L182-L184
CONTRACT_ID: result.family
CONTRACT_VERSION: 1
SOURCE_HYPOTHESES: none
SOURCE_QUANTIFIERS: for every integer k≥1
SOURCE_CONCLUSION: F_k is isolated with μ_k=1296+90k, endpoints 4/7 and 24/7, and positive variance excess k/[91(7+k)(1296+90k)].
CONSTANT_SCOPE: same cone, local chart, and eight approved inputs for the relative theorem
FROZEN_FILE: -
FROZEN_DECL: -
FROZEN_ANCHOR_ID: -
FROZEN_ABI_SHA256: -
DEPS: family.polynomial, family.milnor, family.least, family.greatest, eq:excess, transverse.bernoulli
ROUTES: -
ROUTE_FOR: -
EDGE: family.polynomial | sources/main.tex#manuscript@L175-L177 | Use the same cone and perturbation parameter.
EDGE: family.milnor | sources/main.tex#manuscript@L175-L178 | Use the isolation and Milnor count for general k.
EDGE: family.least | sources/main.tex#manuscript@L176-L178 | Use survival of the lower endpoint.
EDGE: family.greatest | sources/main.tex#manuscript@L176-L178 | Use the reflected upper endpoint.
EDGE: eq:excess | sources/main.tex#manuscript@L182-L184 | Use the total excess formula.
EDGE: transverse.bernoulli | sources/main.tex#manuscript@L182-L184 | Substitute −1/13.
TOPOLOGY_STATUS: REVIEWED
EXTRACTOR: orchestrator
REVIEWER: sol-topology-slices
LEAN_STATUS: NOT_STARTED
LEAN_REF: -
LEAN_NOTE: -
NOTE: -

NODE: counterexample.relative
KIND: theorem
TITLE: The counterexample and family relative to published results
STATEMENT_SOURCE: docs/AUTHOR-RULINGS.md#exact-conditional-declaration@L11-L15
PROOF_SOURCE: sources/main.tex#manuscript@L170-L184
CONTRACT_ID: hertling.counterexample.relative
CONTRACT_VERSION: 1
SOURCE_HYPOTHESES: The normalized isolated spectrum and the eight explicitly listed results in docs/EXTERNAL-INPUTS.md
SOURCE_QUANTIFIERS: one spectrum assignment, then eight literature results, then the fixed instance and the universal family k≥1
SOURCE_CONCLUSION: The joint conclusions of the source theorem and corollary, conditional on the named results.
CONSTANT_SCOPE: The main theorem and family share one spectrum and one choice of the published inputs.
FROZEN_FILE: HertlingVariance/Frozen/CounterexampleOfPublishedResults.lean
FROZEN_DECL: HertlingVariance.counterexample_of_published_results
FROZEN_ANCHOR_ID: hertling-counterexample-relative-v1
FROZEN_ABI_SHA256: b9f082fb0b64d385e8e458ced6ab38d21d2d2c77bf982d8d4f33b4c12f35100c
DEPS: result.main, result.family
ROUTES: -
ROUTE_FOR: -
EDGE: result.main | sources/main.tex#manuscript@L170-L172 | Compute the first witness with exact variance.
EDGE: result.family | sources/main.tex#manuscript@L175-L184 | Close the family result.
TOPOLOGY_STATUS: REVIEWED
EXTRACTOR: orchestrator
REVIEWER: sol-topology-slices
LEAN_STATUS: NOT_STARTED
LEAN_REF: -
LEAN_NOTE: -
NOTE: This anchor is the author-approved conditional theorem.

<!-- BEGIN PROOF DEPGRAPH GENERATED -->
Regenerated by `proof_depgraph.py`; do not hand-edit.

### Dashboard

* Total nodes: **50**
* Frozen anchors: **1**
* Versioned statement contracts: **50**
* Total edges: **99**
* Root-closure nodes: **50**
* Dependency leaves in root closure: **16**
* Assumption boundary leaves: **0**
* External boundary leaves: **12**
* Alternative routes: **4**
* Topology review queue: **0**
* Explicit source gaps: **1**
* Coverage items: **64**; excluded: **8**

### Roots

* `counterexample.relative` [REVIEWED; frozen] — contract `hertling.counterexample.relative@1`

### Topology review queue

* _(none)_

### Dependency leaves in root closure

* `bernoulli` [REVIEWED] — Second Bernoulli polynomial
* `cone.polynomial` [REVIEWED] — The explicit polynomial and its septic cone
* `eq:packet` [REVIEWED] — Spectral packet
* `ext.hertling` [REVIEWED] — Hertling's equality
* `ext.homogeneous-threshold` [REVIEWED] — Threshold for the homogeneous case
* `ext.milnor-bouquet` [REVIEWED] — Milnor fibre bouquet theorem
* `ext.mu-constant` [REVIEWED] — Spectrum constancy
* `ext.saito-generic` [REVIEWED] — Spectrum for general linear perturbation
* `ext.semiweighted` [REVIEWED] — Semiquasihomogeneous Milnor number
* `ext.spectrum-size` [REVIEWED] — Spectrum cardinality
* `ext.steenbrink-cone` [REVIEWED] — Spectrum of the homogeneous cone
* `ext.symmetry` [REVIEWED] — Spectral symmetry
* `ext.weighted-spectrum` [REVIEWED] — Weighted Jacobian spectrum
* `ext.yomdin-milnor` [REVIEWED] — Yomdin isolation and Milnor number
* `ext.yomdin-spectrum` [REVIEWED] — Spectrum of admissible Yomdin perturbations
* `variance` [REVIEWED] — Spectral variance and bound

### Assumption boundary leaves

* _(none)_

### External boundary leaves

* `ext.hertling` [REVIEWED] — Hertling's equality
* `ext.homogeneous-threshold` [REVIEWED] — Threshold for the homogeneous case
* `ext.milnor-bouquet` [REVIEWED] — Milnor fibre bouquet theorem
* `ext.mu-constant` [REVIEWED] — Spectrum constancy
* `ext.saito-generic` [REVIEWED] — Spectrum for general linear perturbation
* `ext.semiweighted` [REVIEWED] — Semiquasihomogeneous Milnor number
* `ext.spectrum-size` [REVIEWED] — Spectrum cardinality
* `ext.steenbrink-cone` [REVIEWED] — Spectrum of the homogeneous cone
* `ext.symmetry` [REVIEWED] — Spectral symmetry
* `ext.weighted-spectrum` [REVIEWED] — Weighted Jacobian spectrum
* `ext.yomdin-milnor` [REVIEWED] — Yomdin isolation and Milnor number
* `ext.yomdin-spectrum` [REVIEWED] — Spectrum of admissible Yomdin perturbations

### Uncovered graph nodes

* _(none)_

### Nodes outside every root closure

* _(none)_

### Explicit source gaps

* `transverse.weighted-action` [REVIEWED] — Weighted monodromy on the model fibre
<!-- END PROOF DEPGRAPH GENERATED -->
