module

public import HertlingVariance.Basic
import HertlingVariance.Internal.Fermat
import HertlingVariance.Internal.SepticCone
import HertlingVariance.Internal.Packets
import HertlingVariance.Internal.TransverseModel
import HertlingVariance.Internal.Variance
import HertlingVariance.Internal.WeightedEndpoints
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.NormNum

/-!
# Assembly of the relative counterexample
-/

public section

open MvPolynomial

namespace HertlingVariance

/-- Transport a spectrum between equal polynomial expressions. -/
private theorem spectrum_eq_of_polynomial_eq
    (spectrum : {n : ℕ} → (p : ComplexPolynomial n) → IsolatedHypersurfaceSingularity p → Multiset ℚ)
    {n : ℕ} {p q : ComplexPolynomial n} (h : p = q)
    (hp : IsolatedHypersurfaceSingularity p) (hq : IsolatedHypersurfaceSingularity q) :
    spectrum p hp = spectrum q hq := by
  subst q
  rfl

/-- The explicit Hertling counterexample and its family, relative to the
listed singularity-theory results for a normalized spectrum on isolated
polynomial germs. -/
theorem prove_counterexample_of_published_results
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
          (milnorNumber (septicFamily k) hk : ℚ) - 5 / 21) := by
  classical
  let gIso := transversePrincipal_isolated
  let fermatIso := fermatSeptic_isolated
  let perm : Equiv.Perm (Fin 3) :=
    (Equiv.swap 0 1).trans (Equiv.swap 0 2)
  have gWeights (i : Fin 3) : 0 < transverseWeights i ∧ 2 * transverseWeights i ≤ 91 := by
    fin_cases i <;> decide
  have gLengths (i : Fin 3) :
      transverseWeights i * transverseLengths i + transverseWeights (perm i) = 91 := by
    fin_cases i <;> decide
  have gSpec : spectrum transversePrincipal gIso = transverseExponents :=
    weightedJacobianSpectrum (by decide) transversePrincipal gIso transverseWeights
      transverseLengths 91 perm (by decide) gWeights gLengths transversePrincipal_isWeighted
  have gMu : milnorNumber transversePrincipal gIso = 90 := by
    rw [← spectrumCardinality (by decide) transversePrincipal gIso, gSpec, transverseExponents_card]
  have baseSpec : spectrum fermatSeptic fermatIso = fermatExponents :=
    weightedJacobianSpectrum (by decide) fermatSeptic fermatIso (fun _ => 1) (fun _ => 6)
      7 (Equiv.refl _) (by decide) (fun _ => by decide) (fun _ => by decide) fermatSeptic_isHomogeneous
  have baseMu : milnorNumber fermatSeptic fermatIso = 1296 := by
    rw [← spectrumCardinality (by decide) fermatSeptic fermatIso, baseSpec, fermatExponents_card]
  let higher : ComplexPolynomial 3 := X 0 ^ 7 + X 1 ^ 7
  have pencil (t : ℂ) : ∃ ht : IsolatedHypersurfaceSingularity (transversePrincipal + C t * higher),
      milnorNumber (transversePrincipal + C t * higher) ht = milnorNumber transversePrincipal gIso :=
    semiquasihomogeneousMilnor (by decide) transversePrincipal higher gIso transverseWeights
      91 (by decide) (fun i => (gWeights i).1) transversePrincipal_isWeighted
      transversePerturbation_isHigher t
  let pencilIso (t : ℂ) := Classical.choose (pencil t)
  have pencilMu (t : ℂ) : milnorNumber (transversePrincipal + C t * higher) (pencilIso t) =
      milnorNumber transversePrincipal gIso := Classical.choose_spec (pencil t)
  have sameSpectrum :=
    muConstantSpectrum (by decide) transversePrincipal higher pencilIso
      (fun t => (pencilMu t).trans (pencilMu 0).symm)
  have chartEq : fourthChart septicCone = transversePrincipal + C (1 : ℂ) * higher := by
    rw [map_one, one_mul]
    exact fourthChart_septicCone
  have principalEq : transversePrincipal + C (0 : ℂ) * higher = transversePrincipal := by
    rw [map_zero, zero_mul, add_zero]
  let chartIso : IsolatedHypersurfaceSingularity (fourthChart septicCone) :=
    chartEq.symm ▸ pencilIso 1
  have chartSpec : spectrum (fourthChart septicCone) chartIso = transverseExponents :=
    (spectrum_eq_of_polynomial_eq spectrum chartEq chartIso (pencilIso 1)).trans
      (sameSpectrum.trans ((spectrum_eq_of_polynomial_eq spectrum principalEq (pencilIso 0) gIso).trans
        gSpec))
  have chartMu : milnorNumber (fourthChart septicCone) chartIso = 90 := by
    rw [← spectrumCardinality (by decide) (fourthChart septicCone) chartIso,
      chartSpec, transverseExponents_card]
  have gMoment : centeredSecondMoment (3 / 2) transverseExponents = 90 * (13 / 7) / 12 := by
    have hl : IsLeast {a | a ∈ spectrum transversePrincipal gIso} (4 / 7) :=
      gSpec.symm ▸ transverseExponents_isLeast
    have hu : IsGreatest {a | a ∈ spectrum transversePrincipal gIso} (17 / 7) :=
      gSpec.symm ▸ transverseExponents_isGreatest
    have hm := hertlingEquality (by decide) transversePrincipal gIso transverseWeights 91
      (fun i => (gWeights i).1) (by decide) transversePrincipal_isWeighted _ _ hl hu
    rw [gSpec, gMu] at hm
    norm_num at hm ⊢
    exact hm
  have baseMoment : centeredSecondMoment 2 fermatExponents = 1296 * (5 / 21) := by
    have hl : IsLeast {a | a ∈ spectrum fermatSeptic fermatIso} (4 / 7) :=
      baseSpec.symm ▸ fermatExponents_isLeast
    have hu : IsGreatest {a | a ∈ spectrum fermatSeptic fermatIso} (24 / 7) :=
      baseSpec.symm ▸ fermatExponents_isGreatest
    have hm := hertlingEquality (by decide) fermatSeptic fermatIso (fun _ => 1) 7
      (fun _ => by decide) (by decide) fermatSeptic_isHomogeneous _ _ hl hu
    rw [baseSpec, baseMu] at hm
    norm_num at hm ⊢
    exact hm
  have family (k : ℕ) (hk : 1 ≤ k) :
      ∃ hi : IsolatedHypersurfaceSingularity (septicFamily k),
        milnorNumber (septicFamily k) hi = 1296 + 90 * k ∧
        IsLeast {a | a ∈ spectrum (septicFamily k) hi} (4 / 7) ∧
        IsGreatest {a | a ∈ spectrum (septicFamily k) hi} (24 / 7) ∧
        centeredSecondMoment 2 (spectrum (septicFamily k) hi) /
          (milnorNumber (septicFamily k) hi : ℚ) - 5 / 21 =
            (k : ℚ) / (91 * (7 + (k : ℚ)) * (1296 + 90 * (k : ℚ))) ∧
        0 < centeredSecondMoment 2 (spectrum (septicFamily k) hi) /
          (milnorNumber (septicFamily k) hi : ℚ) - 5 / 21 := by
    obtain ⟨hi, hmu⟩ := yomdinMilnor septicCone septicCone_isHomogeneous
      septicCone_criticalPoint_iff chartIso k hk
    change milnorNumber (septicFamily k) hi = _ at hmu
    rw [chartMu, Nat.mul_comm k 90] at hmu
    have hpackets := yomdinSpectrum septicCone septicCone_isHomogeneous
      septicCone_criticalPoint_iff chartIso k hk hi
    rw [chartSpec] at hpackets
    have hlo := isLeast_of_packet_replacement fermatExponents_isLeast
      (fun _ ha => transverseExponents_isLeast.2 ha) hpackets
    have hreflection := spectralSymmetry (by decide) (septicFamily k) hi
    have hhi : IsGreatest {a | a ∈ spectrum (septicFamily k) hi} (24 / 7) := by
      have h := isGreatest_of_symmetric hlo hreflection
      norm_num at h ⊢
      exact h
    have hexc := variance_excess_of_packet_replacement k (milnorNumber (septicFamily k) hi)
      (spectrum (septicFamily k) hi) transverseExponents hmu hpackets
      transverseExponents_card baseMoment gMoment transverseBernoulliSum
    refine ⟨hi, hmu, hlo, hhi, hexc, ?_⟩
    rw [hexc]
    exact div_pos (Nat.cast_pos.mpr (by omega)) (mul_pos
      (mul_pos (by norm_num) (add_pos_of_pos_of_nonneg (by norm_num) (Nat.cast_nonneg k)))
      (add_pos_of_pos_of_nonneg (by norm_num) (mul_nonneg (by norm_num) (Nat.cast_nonneg k))))
  refine ⟨?_, family⟩
  obtain ⟨hi, hmu, hlo, hhi, hexc, _⟩ := family 1 (by decide)
  refine ⟨hi, hmu, hlo, hhi, ?_⟩
  have h :
      centeredSecondMoment 2 (spectrum (septicFamily 1) hi) /
        (milnorNumber (septicFamily 1) hi : ℚ) - 5 / 21 = 1 / 1009008 := by
    norm_num at hexc ⊢
    exact hexc
  exact (eq_add_of_sub_eq h).trans (add_comm _ _)

end HertlingVariance
