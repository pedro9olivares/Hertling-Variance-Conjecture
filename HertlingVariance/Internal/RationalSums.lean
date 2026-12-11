module

public import Mathlib.Algebra.BigOperators.Group.Multiset.Basic
public import Mathlib.Data.Multiset.Range
public import Mathlib.Data.Rat.BigOperators
import Mathlib.Tactic.Ring

/-!
# A second-moment identity for a finite affine progression
-/

public section

namespace HertlingVariance

theorem sum_range_affine_sq (n : ℕ) (u v : ℚ) :
    ((Multiset.range n).map (fun j : ℕ => (u + v * (j : ℚ)) ^ 2)).sum =
      (n : ℚ) * u ^ 2 + u * v * (n : ℚ) * ((n : ℚ) - 1) +
        v ^ 2 * (n : ℚ) * ((n : ℚ) - 1) * (2 * (n : ℚ) - 1) / 6 := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Multiset.range_succ, Multiset.map_cons, Multiset.sum_cons, ih, Nat.cast_succ]
    ring

end HertlingVariance
