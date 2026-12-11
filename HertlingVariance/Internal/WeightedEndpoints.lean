module

public import HertlingVariance.Internal.Residues
import Mathlib.Tactic.NormNum

/-!
# Endpoints of the Fermat and transverse weighted exponent multisets
-/

public section

namespace HertlingVariance

private theorem isLeast_weightedExponents {S : List ℕ} {d : ℕ}
    (degree : ℚ) (hdegree : 0 < degree) (hd : d ∈ S) (h : ∀ a ∈ S, d ≤ a) :
    IsLeast {a | a ∈ (S.map (fun m : ℕ => (m : ℚ) / degree) : Multiset ℚ)} (d / degree) := by
  constructor
  · change (d : ℚ) / degree ∈ S.map (fun m : ℕ => (m : ℚ) / degree)
    exact List.mem_map.mpr ⟨d, hd, rfl⟩
  · intro a ha
    change a ∈ S.map (fun m : ℕ => (m : ℚ) / degree) at ha
    obtain ⟨m, hm, rfl⟩ := List.mem_map.mp ha
    exact div_le_div_of_nonneg_right (by exact_mod_cast h m hm) hdegree.le

private theorem isGreatest_weightedExponents {S : List ℕ} {d : ℕ}
    (degree : ℚ) (hdegree : 0 < degree) (hd : d ∈ S) (h : ∀ a ∈ S, a ≤ d) :
    IsGreatest {a | a ∈ (S.map (fun m : ℕ => (m : ℚ) / degree) : Multiset ℚ)} (d / degree) := by
  constructor
  · change (d : ℚ) / degree ∈ S.map (fun m : ℕ => (m : ℚ) / degree)
    exact List.mem_map.mpr ⟨d, hd, rfl⟩
  · intro a ha
    change a ∈ S.map (fun m : ℕ => (m : ℚ) / degree) at ha
    obtain ⟨m, hm, rfl⟩ := List.mem_map.mp ha
    exact div_le_div_of_nonneg_right (by exact_mod_cast h m hm) hdegree.le

private theorem fermatDegrees_bounds :
    ∀ d ∈ weightedDegrees (fun _ : Fin 4 => 1) (fun _ => 6), 4 ≤ d ∧ d ≤ 24 := by
  have checked : (weightedDegrees (fun _ : Fin 4 => 1) (fun _ => 6)).all
      (fun d => decide (4 ≤ d ∧ d ≤ 24)) = true := by decide +kernel
  exact fun d hd => of_decide_eq_true (List.all_eq_true.mp checked d hd)

private theorem transverseDegrees_bounds :
    ∀ d ∈ transverseDegrees, 52 ≤ d ∧ d ≤ 221 := by
  have checked : transverseDegrees.all
      (fun d => decide (52 ≤ d ∧ d ≤ 221)) = true := by decide +kernel
  exact fun d hd => of_decide_eq_true (List.all_eq_true.mp checked d hd)

theorem fermatExponents_card : fermatExponents.card = 1296 := by
  decide +kernel

theorem fermatExponents_isLeast : IsLeast {a | a ∈ fermatExponents} (4 / 7) :=
  isLeast_weightedExponents 7 (by decide) (by decide) fun d hd => (fermatDegrees_bounds d hd).1

theorem fermatExponents_isGreatest : IsGreatest {a | a ∈ fermatExponents} (24 / 7) :=
  isGreatest_weightedExponents 7 (by decide) (by decide +kernel)
    fun d hd => (fermatDegrees_bounds d hd).2

theorem transverseExponents_isLeast : IsLeast {a | a ∈ transverseExponents} (4 / 7) := by
  have h := isLeast_weightedExponents (S := transverseDegrees) (d := 52)
    91 (by decide) (by decide) fun d hd => (transverseDegrees_bounds d hd).1
  have hmin : ((52 : ℕ) : ℚ) / 91 = 4 / 7 := by decide +kernel
  rw [hmin] at h
  exact h

theorem transverseExponents_isGreatest :
    IsGreatest {a | a ∈ transverseExponents} (17 / 7) := by
  have h := isGreatest_weightedExponents (S := transverseDegrees) (d := 221)
    91 (by decide) (by decide) fun d hd => (transverseDegrees_bounds d hd).2
  have hmax : ((221 : ℕ) : ℚ) / 91 = 17 / 7 := by decide +kernel
  rw [hmax] at h
  exact h

end HertlingVariance
