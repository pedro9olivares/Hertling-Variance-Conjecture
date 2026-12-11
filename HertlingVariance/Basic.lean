module

public import HertlingVariance.SpectrumArithmetic
public import Mathlib.Algebra.MvPolynomial.PDeriv
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Data.Fin.VecNotation
public import Mathlib.LinearAlgebra.Dimension.Finrank
public import Mathlib.RingTheory.Ideal.Quotient.Operations
public import Mathlib.RingTheory.Localization.AtPrime.Basic
public import Mathlib.RingTheory.MvPolynomial.Homogeneous

/-!
# The septic family and its numerical invariants

All spectral numbers use the normalization in which symmetry in `n`
variables is about `n / 2`.
-/

@[expose] public section

open MvPolynomial
open scoped Topology

namespace HertlingVariance

/-- The polynomial ring on `n` ordered complex coordinates. -/
abbrev ComplexPolynomial (n : ℕ) := MvPolynomial (Fin n) ℂ

/-- The homogeneous leading term of the manuscript's counterexample. -/
noncomputable def septicCone : ComplexPolynomial 4 :=
  X 0 ^ 7 + X 1 ^ 7 + X 0 * X 2 ^ 6 + X 3 * X 1 ^ 5 * X 2 +
    X 3 ^ 3 * X 0 ^ 3 * X 1

/-- The perturbation with excess degree `k`. -/
noncomputable def septicFamily (k : ℕ) : ComplexPolynomial 4 :=
  septicCone + X 3 ^ (7 + k)

/-- The four-variable Fermat septic. -/
noncomputable def fermatSeptic : ComplexPolynomial 4 :=
  X 0 ^ 7 + X 1 ^ 7 + X 2 ^ 7 + X 3 ^ 7

/-- Dehomogenize at the fourth coordinate. -/
noncomputable def fourthChart (p : ComplexPolynomial 4) : ComplexPolynomial 3 :=
  eval₂Hom C ![X 0, X 1, X 2, 1] p

/-- The degree-91 weighted principal part of the transverse chart. -/
noncomputable def transversePrincipal : ComplexPolynomial 3 :=
  X 0 ^ 3 * X 1 + X 1 ^ 5 * X 2 + X 0 * X 2 ^ 6

/-- A point at which all coordinate partial derivatives vanish. -/
def CriticalPoint {n : ℕ} (p : ComplexPolynomial n) (z : Fin n → ℂ) : Prop :=
  ∀ i, eval z (pderiv i p) = 0

/-- The origin is critical and is the only critical point in a neighborhood. -/
def IsolatedCriticalPoint {n : ℕ} (p : ComplexPolynomial n) : Prop :=
  CriticalPoint p 0 ∧ ∀ᶠ z in 𝓝 (0 : Fin n → ℂ), CriticalPoint p z → z = 0

/-- A polynomial vanishing at the origin and having an isolated critical point there. -/
def IsolatedHypersurfaceSingularity {n : ℕ} (p : ComplexPolynomial n) : Prop :=
  eval (0 : Fin n → ℂ) p = 0 ∧ IsolatedCriticalPoint p

/-- The maximal ideal of polynomial functions vanishing at the origin. -/
noncomputable def originIdeal (n : ℕ) : Ideal (ComplexPolynomial n) :=
  RingHom.ker (eval (0 : Fin n → ℂ))

instance (n : ℕ) : (originIdeal n).IsMaximal :=
  RingHom.ker_isMaximal_of_surjective (eval (0 : Fin n → ℂ)) fun z =>
    ⟨C z, eval_C z⟩

/-- The local polynomial ring at the origin. -/
noncomputable abbrev OriginLocalRing (n : ℕ) := Localization.AtPrime (originIdeal n)

noncomputable instance (n : ℕ) : Algebra ℂ (OriginLocalRing n) :=
  (algebraMap (ComplexPolynomial n) (OriginLocalRing n)).comp C |>.toAlgebra

/-- The ideal of the coordinate derivatives in the local polynomial ring. -/
noncomputable def localJacobianIdeal {n : ℕ} (p : ComplexPolynomial n) :
    Ideal (OriginLocalRing n) :=
  Ideal.span (Set.range fun i : Fin n =>
    algebraMap (ComplexPolynomial n) (OriginLocalRing n) (pderiv i p))

/-- The dimension of the local polynomial Jacobian algebra of an isolated germ. -/
noncomputable def milnorNumber {n : ℕ} (p : ComplexPolynomial n)
    (_ : IsolatedHypersurfaceSingularity p) : ℕ :=
  Module.finrank ℂ (OriginLocalRing n ⧸ localJacobianIdeal p)

end HertlingVariance
