module

public import HertlingVariance.Basic
import HertlingVariance.Internal.Relative

public section

open MvPolynomial

namespace HertlingVariance

-- FROZEN_ANCHOR_PREFIX_BEGIN
/-- The explicit Hertling counterexample and its family, relative to the
listed singularity-theory results for a normalized spectrum on isolated
polynomial germs. -/
theorem counterexample_of_published_results
    (spectrum : {n : ℕ} → (p : ComplexPolynomial n) →
      IsolatedHypersurfaceSingularity p → Multiset ℚ)
    (spectrumCardinality :
      ∀ {n : ℕ}, 0 < n → ∀ (p : ComplexPolynomial n) (hp : IsolatedHypersurfaceSingularity p),
        (spectrum p hp).card = milnorNumber p hp)
    (weightedJacobianSpectrum :
      ∀ {n : ℕ}, 0 < n → ∀ (p : ComplexPolynomial n) (hp : IsolatedHypersurfaceSingularity p)
        (weights lengths : Fin n → ℕ) (degree : ℕ) (perm : Equiv.Perm (Fin n)),
        0 < degree →
        (∀ i, 0 < weights i ∧ 2 * weights i ≤ degree) →
        (∀ i, weights i * lengths i + weights (perm i) = degree) →
        p.IsWeightedHomogeneous weights degree →
        spectrum p hp =
          ((weightedDegrees weights lengths).map fun d : ℕ => (d : ℚ) / degree : List ℚ))
    (semiquasihomogeneousMilnor :
      ∀ {n : ℕ}, 0 < n → ∀ (p q : ComplexPolynomial n) (hp : IsolatedHypersurfaceSingularity p)
        (weights : Fin n → ℕ) (degree : ℕ),
        0 < degree →
        (∀ i, 0 < weights i) →
        p.IsWeightedHomogeneous weights degree →
        (∀ d ∈ q.support, degree < Finsupp.weight weights d) →
        ∀ t : ℂ, ∃ ht : IsolatedHypersurfaceSingularity (p + C t * q),
          milnorNumber (p + C t * q) ht = milnorNumber p hp)
    (muConstantSpectrum :
      ∀ {n : ℕ}, 0 < n → ∀ (p q : ComplexPolynomial n)
        (isolated : ∀ t : ℂ, IsolatedHypersurfaceSingularity (p + C t * q)),
        (∀ t : ℂ, milnorNumber (p + C t * q) (isolated t) =
          milnorNumber (p + C 0 * q) (isolated 0)) →
        spectrum (p + C 1 * q) (isolated 1) = spectrum (p + C 0 * q) (isolated 0))
    (yomdinMilnor :
      ∀ (h : ComplexPolynomial 4), h.IsHomogeneous 7 →
        (∀ z : Fin 4 → ℂ, CriticalPoint h z ↔ z 0 = 0 ∧ z 1 = 0 ∧ z 2 = 0) →
        ∀ (hChart : IsolatedHypersurfaceSingularity (fourthChart h)) (k : ℕ), 1 ≤ k →
          ∃ hk : IsolatedHypersurfaceSingularity (h + X 3 ^ (7 + k)),
            milnorNumber (h + X 3 ^ (7 + k)) hk =
              6 ^ 4 + k * milnorNumber (fourthChart h) hChart)
    (yomdinSpectrum :
      ∀ (h : ComplexPolynomial 4), h.IsHomogeneous 7 →
        (∀ z : Fin 4 → ℂ, CriticalPoint h z ↔ z 0 = 0 ∧ z 1 = 0 ∧ z 2 = 0) →
        ∀ (hChart : IsolatedHypersurfaceSingularity (fourthChart h)) (k : ℕ), 1 ≤ k →
          ∀ hk : IsolatedHypersurfaceSingularity (h + X 3 ^ (7 + k)),
            spectrum (h + X 3 ^ (7 + k)) hk +
                (spectrum (fourthChart h) hChart).bind (packet 7) =
              fermatExponents + (spectrum (fourthChart h) hChart).bind (packet (7 + k)))
    (hertlingEquality :
      ∀ {n : ℕ}, 0 < n → ∀ (p : ComplexPolynomial n) (hp : IsolatedHypersurfaceSingularity p)
        (weights : Fin n → ℕ) (degree : ℕ),
        (∀ i, 0 < weights i) → 0 < degree → p.IsWeightedHomogeneous weights degree →
        ∀ (lower upper : ℚ), IsLeast {a | a ∈ spectrum p hp} lower →
          IsGreatest {a | a ∈ spectrum p hp} upper →
          centeredSecondMoment ((n : ℚ) / 2) (spectrum p hp) =
            (milnorNumber p hp : ℚ) * (upper - lower) / 12)
    (spectralSymmetry :
      ∀ {n : ℕ}, 0 < n → ∀ (p : ComplexPolynomial n) (hp : IsolatedHypersurfaceSingularity p),
        (spectrum p hp).map (fun a => (n : ℚ) - a) = spectrum p hp) :
    (∃ hf : IsolatedHypersurfaceSingularity (septicFamily 1),
      milnorNumber (septicFamily 1) hf = 1386 ∧
      IsLeast {a | a ∈ spectrum (septicFamily 1) hf} (4 / 7) ∧
      IsGreatest {a | a ∈ spectrum (septicFamily 1) hf} (24 / 7) ∧
      centeredSecondMoment 2 (spectrum (septicFamily 1) hf) /
        (milnorNumber (septicFamily 1) hf : ℚ) = 5 / 21 + 1 / 1009008) ∧
    (∀ k : ℕ, 1 ≤ k →
      ∃ hk : IsolatedHypersurfaceSingularity (septicFamily k),
        milnorNumber (septicFamily k) hk = 1296 + 90 * k ∧
        IsLeast {a | a ∈ spectrum (septicFamily k) hk} (4 / 7) ∧
        IsGreatest {a | a ∈ spectrum (septicFamily k) hk} (24 / 7) ∧
        centeredSecondMoment 2 (spectrum (septicFamily k) hk) /
          (milnorNumber (septicFamily k) hk : ℚ) - 5 / 21 =
            (k : ℚ) / (91 * (7 + (k : ℚ)) * (1296 + 90 * (k : ℚ))) ∧
        0 < centeredSecondMoment 2 (spectrum (septicFamily k) hk) /
          (milnorNumber (septicFamily k) hk : ℚ) - 5 / 21) :=
  -- FROZEN_ANCHOR_PROOF_BEGIN
  by exact HertlingVariance.prove_counterexample_of_published_results spectrum spectrumCardinality weightedJacobianSpectrum semiquasihomogeneousMilnor muConstantSpectrum yomdinMilnor yomdinSpectrum hertlingEquality spectralSymmetry
  -- FROZEN_ANCHOR_PROOF_END
-- FROZEN_ANCHOR_SUFFIX_BEGIN

end HertlingVariance

-- FROZEN_ANCHOR_SUFFIX_END
