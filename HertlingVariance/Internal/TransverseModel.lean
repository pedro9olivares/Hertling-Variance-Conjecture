module

public import HertlingVariance.Basic
public import HertlingVariance.Internal.Residues
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum

/-!
# The transverse weighted model

This file verifies the local polynomial in the chart at the unique singular
point of the septic cone.
-/

@[expose] public section

open MvPolynomial

namespace HertlingVariance

private theorem transversePrincipal_critical_eq_zero (z : Fin 3 → ℂ)
    (hz : CriticalPoint transversePrincipal z) : z = 0 := by
  have hp0 : 3 * z 0 ^ 2 * z 1 + z 2 ^ 6 = 0 := by
    have h := hz 0
    norm_num [transversePrincipal, pderiv_mul, pderiv_pow, pderiv_X, Pi.single_apply] at h
    linear_combination h
  have hp1 : z 0 ^ 3 + 5 * z 1 ^ 4 * z 2 = 0 := by
    have h := hz 1
    norm_num [transversePrincipal, pderiv_mul, pderiv_pow, pderiv_X, Pi.single_apply] at h
    linear_combination h
  have hp2 : z 1 ^ 5 + 6 * z 0 * z 2 ^ 5 = 0 := by
    have h := hz 2
    norm_num [transversePrincipal, pderiv_mul, pderiv_pow, pderiv_X, Pi.single_apply] at h
    linear_combination h
  by_cases hx : z 0 = 0
  · have hz6 : z 2 ^ 6 = 0 := by simpa [hx] using hp0
    have hz0 : z 2 = 0 := by
      by_contra h
      exact (pow_ne_zero 6 h) hz6
    have hy5 : z 1 ^ 5 = 0 := by simpa [hx, hz0] using hp2
    have hy0 : z 1 = 0 := by
      by_contra h
      exact (pow_ne_zero 5 h) hy5
    funext i
    fin_cases i <;> simp [hx, hy0, hz0]
  · let A : ℂ := z 0 ^ 3 * z 1
    let B : ℂ := z 1 ^ 5 * z 2
    let C : ℂ := z 0 * z 2 ^ 6
    have hlog0 : 3 * A + C = 0 := by
      dsimp [A, C]
      calc
        3 * (z 0 ^ 3 * z 1) + z 0 * z 2 ^ 6 =
            z 0 * (3 * z 0 ^ 2 * z 1 + z 2 ^ 6) := by ring
        _ = 0 := by rw [hp0]; ring
    have hlog1 : A + 5 * B = 0 := by
      dsimp [A, B]
      calc
        z 0 ^ 3 * z 1 + 5 * (z 1 ^ 5 * z 2) =
            z 1 * (z 0 ^ 3 + 5 * z 1 ^ 4 * z 2) := by ring
        _ = 0 := by rw [hp1]; ring
    have hlog2 : B + 6 * C = 0 := by
      dsimp [B, C]
      calc
        z 1 ^ 5 * z 2 + 6 * (z 0 * z 2 ^ 6) =
            z 2 * (z 1 ^ 5 + 6 * z 0 * z 2 ^ 5) := by ring
        _ = 0 := by rw [hp2]; ring
    have hB : B = 0 := by
      have h91 : (91 : ℂ) * B = 0 := by
        calc
          (91 : ℂ) * B = (B + 6 * C) - 6 * (3 * A + C) + 18 * (A + 5 * B) := by ring
          _ = 0 := by rw [hlog2, hlog0, hlog1]; ring
      exact (mul_eq_zero.mp h91).resolve_left (by norm_num)
    have hy : z 1 ≠ 0 := by
      intro hy
      apply hx
      have hzero : z 0 ^ 3 = 0 := by simpa [hy] using hp1
      exact (pow_eq_zero_iff (by decide : 3 ≠ 0)).mp hzero
    have hz : z 2 ≠ 0 := by
      intro hz
      apply hx
      have hzero : z 0 ^ 3 = 0 := by simpa [hz] using hp1
      exact (pow_eq_zero_iff (by decide : 3 ≠ 0)).mp hzero
    have hBne : B ≠ 0 := by
      dsimp [B]
      exact mul_ne_zero (pow_ne_zero 5 hy) hz
    exact (hBne hB).elim

theorem transversePrincipal_isolated : IsolatedHypersurfaceSingularity transversePrincipal := by
  refine ⟨?_, ?_⟩
  · simp [transversePrincipal]
  · refine ⟨?_, ?_⟩
    · intro i
      fin_cases i <;> simp [transversePrincipal, pderiv_X]
    · filter_upwards [] with z hz
      exact transversePrincipal_critical_eq_zero z hz

theorem transversePrincipal_isWeighted :
    transversePrincipal.IsWeightedHomogeneous transverseWeights 91 := by
  have hx : IsWeightedHomogeneous transverseWeights (X 0 : ComplexPolynomial 3) 25 := by
    simpa [transverseWeights] using
      (MvPolynomial.isWeightedHomogeneous_X (R := ℂ) transverseWeights (0 : Fin 3))
  have hy : IsWeightedHomogeneous transverseWeights (X 1 : ComplexPolynomial 3) 16 := by
    simpa [transverseWeights] using
      (MvPolynomial.isWeightedHomogeneous_X (R := ℂ) transverseWeights (1 : Fin 3))
  have hz : IsWeightedHomogeneous transverseWeights (X 2 : ComplexPolynomial 3) 11 := by
    simpa [transverseWeights] using
      (MvPolynomial.isWeightedHomogeneous_X (R := ℂ) transverseWeights (2 : Fin 3))
  have h₁ : IsWeightedHomogeneous transverseWeights
      (X 0 ^ 3 * X 1 : ComplexPolynomial 3) 91 := by
    simpa [transverseWeights] using (hx.pow 3).mul hy
  have h₂ : IsWeightedHomogeneous transverseWeights
      (X 1 ^ 5 * X 2 : ComplexPolynomial 3) 91 := by
    simpa [transverseWeights] using (hy.pow 5).mul hz
  have h₃ : IsWeightedHomogeneous transverseWeights
      (X 0 * X 2 ^ 6 : ComplexPolynomial 3) 91 := by
    simpa [transverseWeights] using hx.mul (hz.pow 6)
  exact (h₁.add h₂).add h₃

theorem fourthChart_septicCone :
    fourthChart septicCone = transversePrincipal +
      (MvPolynomial.X 0 ^ 7 + MvPolynomial.X 1 ^ 7) := by
  simp [fourthChart, septicCone, transversePrincipal]
  ring

theorem transversePerturbation_isHigher (d : Fin 3 →₀ ℕ)
    (hd : d ∈ (MvPolynomial.X 0 ^ 7 + MvPolynomial.X 1 ^ 7 : ComplexPolynomial 3).support) :
    91 < Finsupp.weight transverseWeights d := by
  classical
  have hd' : d ∈ (MvPolynomial.X 0 ^ 7 : ComplexPolynomial 3).support ∪
      (MvPolynomial.X 1 ^ 7 : ComplexPolynomial 3).support :=
    MvPolynomial.support_add hd
  rcases Finset.mem_union.mp hd' with h | h
  · rw [MvPolynomial.support_X_pow] at h
    rw [Finset.mem_singleton] at h
    subst d
    norm_num [Finsupp.weight_single, transverseWeights]
  · rw [MvPolynomial.support_X_pow] at h
    rw [Finset.mem_singleton] at h
    subst d
    norm_num [Finsupp.weight_single, transverseWeights]

end HertlingVariance
