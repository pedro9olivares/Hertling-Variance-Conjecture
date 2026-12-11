module

public import Mathlib.Algebra.BigOperators.Group.Multiset.Basic
public import Mathlib.Data.Multiset.Bind
public import Mathlib.Data.Multiset.Range
public import Mathlib.Data.Rat.Floor

/-!
# Finite spectral arithmetic

All spectral numbers use the normalization in which symmetry in `n`
variables is about `n / 2`.
-/

@[expose] public section

namespace HertlingVariance

/-- The second Bernoulli polynomial. -/
def bernoulliTwo (u : ℚ) : ℚ := u ^ 2 - u + 1 / 6

/-- The length-`q` spectral packet for a homogeneous leading term of degree seven. -/
def packet (q : ℕ) (a : ℚ) : Multiset ℚ :=
  (Multiset.range q).map fun j : ℕ => a + ((j : ℚ) + (1 - Int.fract (7 * a))) / q

/-- The sum of squared deviations from a specified centre, with multiplicity. -/
def centeredSecondMoment (centre : ℚ) (spectrum : Multiset ℚ) : ℚ :=
  (spectrum.map fun a => (a - centre) ^ 2).sum

/-- Weighted exponent sums with multiplicities, including the constant shift
from the volume form. Each coordinate index runs from 1 through its length. -/
def weightedDegrees {n : ℕ} (weights lengths : Fin n → ℕ) : List ℕ :=
  (List.ofFn fun i => (List.range (lengths i)).map fun j => weights i * (j + 1))
    |>.foldr (fun offsets sums => offsets.flatMap fun offset => sums.map (offset + ·)) [0]

/-- The explicit Fermat-septic exponents in the Yomdin correction formula. -/
def fermatExponents : Multiset ℚ :=
  ((weightedDegrees (fun _ : Fin 4 => 1) (fun _ => 6)).map
    (fun d : ℕ => (d : ℚ) / 7) : List ℚ)

end HertlingVariance
