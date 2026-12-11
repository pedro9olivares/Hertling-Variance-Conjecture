module

public import HertlingVariance.Basic

import Mathlib.Tactic.FinCases
import Mathlib.Tactic.NormNum

/-!
# Fermat septic

Elementary isolation and homogeneity facts for the four-variable Fermat septic.
-/

public section

open MvPolynomial

namespace HertlingVariance

theorem fermatSeptic_isolated : IsolatedHypersurfaceSingularity fermatSeptic := by
  refine ⟨?_, ?_⟩
  · simp [fermatSeptic]
  · refine ⟨?_, Filter.Eventually.of_forall ?_⟩
    · intro i
      fin_cases i <;> norm_num [fermatSeptic, pderiv_pow, pderiv_X, Pi.single_apply]
    · intro z hz
      funext i
      have hi : eval z (pderiv i fermatSeptic) = 0 := hz i
      have hpow : (7 : ℂ) * z i ^ 6 = 0 := by
        fin_cases i <;> simpa [fermatSeptic, pderiv_pow, pderiv_X, Pi.single_apply] using hi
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
