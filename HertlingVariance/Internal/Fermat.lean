module

public import HertlingVariance.Basic

/-!
# Fermat septic

Elementary isolation and homogeneity facts for the four-variable Fermat septic.
-/

public section

open MvPolynomial

namespace HertlingVariance

private theorem eval_pderiv_fermatSeptic (z : Fin 4 → ℂ) (i : Fin 4) :
    eval z (pderiv i fermatSeptic) = 7 * z i ^ 6 := by
  fin_cases i <;> simp [fermatSeptic, pderiv_X]

theorem fermatSeptic_isolated : IsolatedHypersurfaceSingularity fermatSeptic := by
  refine ⟨?_, ?_⟩
  · simp [fermatSeptic]
  · refine ⟨?_, Filter.Eventually.of_forall ?_⟩
    · intro i
      rw [eval_pderiv_fermatSeptic]
      simp
    · intro z hz
      funext i
      have hpow : (7 : ℂ) * z i ^ 6 = 0 :=
        (eval_pderiv_fermatSeptic z i).symm.trans (hz i)
      have hpow0 : z i ^ 6 = 0 :=
        (mul_eq_zero.mp hpow).resolve_left (by norm_num)
      exact (pow_eq_zero_iff (by decide : 6 ≠ 0)).mp hpow0

theorem fermatSeptic_isHomogeneous : fermatSeptic.IsHomogeneous 7 := by
  unfold fermatSeptic
  exact
    (((isHomogeneous_X_pow (0 : Fin 4) 7).add
        (isHomogeneous_X_pow (1 : Fin 4) 7)).add
      (isHomogeneous_X_pow (2 : Fin 4) 7)).add
      (isHomogeneous_X_pow (3 : Fin 4) 7)

end HertlingVariance
