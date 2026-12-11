module

public import HertlingVariance.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FinCases

public section

open MvPolynomial

namespace HertlingVariance

/-- Every monomial of the cone has ordinary degree seven. -/
theorem septicCone_isHomogeneous : septicCone.IsHomogeneous 7 := by
  unfold septicCone
  apply IsHomogeneous.add
  · apply IsHomogeneous.add
    · apply IsHomogeneous.add
      · exact (isHomogeneous_X_pow 0 7).add (isHomogeneous_X_pow 1 7)
      · exact (isHomogeneous_X ℂ 0).mul (isHomogeneous_X_pow 2 6)
    · exact ((isHomogeneous_X ℂ 3).mul (isHomogeneous_X_pow 1 5)).mul
        (isHomogeneous_X ℂ 2)
  · exact ((isHomogeneous_X_pow 3 3).mul (isHomogeneous_X_pow 0 3)).mul
      (isHomogeneous_X ℂ 1)

private theorem gradients (z : Fin 4 → ℂ) :
    CriticalPoint septicCone z ↔
      (7 * z 0 ^ 6 + z 2 ^ 6 + 3 * z 3 ^ 3 * z 0 ^ 2 * z 1 = 0) ∧
      (7 * z 1 ^ 6 + 5 * z 3 * z 1 ^ 4 * z 2 + z 3 ^ 3 * z 0 ^ 3 = 0) ∧
      (6 * z 0 * z 2 ^ 5 + z 3 * z 1 ^ 5 = 0) ∧
      (z 1 ^ 5 * z 2 + 3 * z 3 ^ 2 * z 0 ^ 3 * z 1 = 0) := by
  simp only [CriticalPoint, septicCone, pderiv_mul, pderiv_pow,
    pderiv_X, map_add, map_mul, map_pow, eval_X, map_natCast]
  constructor
  · intro h
    have h0 := h 0
    have h1 := h 1
    have h2 := h 2
    have h3 := h 3
    norm_num at h0 h1 h2 h3
    constructor
    · linear_combination h0
    constructor
    · linear_combination h1
    constructor
    · linear_combination h2
    · linear_combination h3
  · rintro ⟨h0, h1, h2, h3⟩ i
    fin_cases i <;> norm_num [Pi.single_apply]
    · linear_combination h0
    · linear_combination h1
    · linear_combination h2
    · linear_combination h3

/-- The critical locus of the septic cone is precisely its fourth coordinate axis. -/
theorem septicCone_criticalPoint_iff (z : Fin 4 → ℂ) :
    CriticalPoint septicCone z ↔ z 0 = 0 ∧ z 1 = 0 ∧ z 2 = 0 := by
  rw [gradients]
  constructor
  · rintro ⟨h0, h1, h2, h3⟩
    let m1 := z 0 ^ 7
    let m2 := z 1 ^ 7
    let m3 := z 0 * z 2 ^ 6
    let m4 := z 3 * z 1 ^ 5 * z 2
    let m5 := z 3 ^ 3 * z 0 ^ 3 * z 1
    have e0 : 7 * m1 + m3 + 3 * m5 = 0 := by
      dsimp [m1, m3, m5]
      linear_combination z 0 * h0
    have e1 : 7 * m2 + 5 * m4 + m5 = 0 := by
      dsimp [m2, m4, m5]
      linear_combination z 1 * h1
    have e2 : 6 * m3 + m4 = 0 := by
      dsimp [m3, m4]
      linear_combination z 2 * h2
    have e3 : m4 + 3 * m5 = 0 := by
      dsimp [m4, m5]
      linear_combination z 3 * h3
    have hm4 : m4 = -6 * m3 := by linear_combination e2
    have hm5 : m5 = 2 * m3 := by linear_combination (e3 - e2) / 3
    have hm2 : m2 = 4 * m3 := by
      linear_combination e1 / 7 - 5 * e2 / 7 - (e3 - e2) / 21
    have hm1 : m1 = -m3 := by
      linear_combination (e0 - e3 + e2) / 7
    -- The exponent relation among the five monomials in the source.
    have hrel : m2 ^ 4 * m3 * m5 ^ 2 = m1 * m4 ^ 6 := by
      dsimp [m1, m2, m3, m4, m5]
      ring
    rw [hm1, hm2, hm4, hm5] at hrel
    have hp : (47680 : ℂ) * m3 ^ 7 = 0 := by linear_combination hrel
    have hm3 : m3 = 0 := by
      have : m3 ^ 7 = 0 := (mul_eq_zero.mp hp).resolve_left (by norm_num)
      exact ((pow_eq_zero_iff (by decide : 7 ≠ 0)).mp this)
    have hz0 : z 0 = 0 := by
      have : z 0 ^ 7 = 0 := by change m1 = 0; rw [hm1, hm3]; ring
      exact (pow_eq_zero_iff (by decide : 7 ≠ 0)).mp this
    have hz1 : z 1 = 0 := by
      have : z 1 ^ 7 = 0 := by change m2 = 0; rw [hm2, hm3]; ring
      exact (pow_eq_zero_iff (by decide : 7 ≠ 0)).mp this
    have hz2 : z 2 = 0 := by
      have : z 2 ^ 6 = 0 := by simpa [hz0, hz1] using h0
      exact (pow_eq_zero_iff (by decide : 6 ≠ 0)).mp this
    exact ⟨hz0, hz1, hz2⟩
  · rintro ⟨hz0, hz1, hz2⟩
    simp [hz0, hz1, hz2]

end HertlingVariance
