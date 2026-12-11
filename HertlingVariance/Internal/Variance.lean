module

public import HertlingVariance.SpectrumArithmetic
import HertlingVariance.Internal.Packets
import Mathlib.Algebra.BigOperators.Ring.Multiset
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.NormNum

/-!
# Variance of a spectrum obtained by packet replacement
-/

public section

namespace HertlingVariance

private theorem moment_add (c : ℚ) (S T : Multiset ℚ) :
    centeredSecondMoment c (S + T) =
      centeredSecondMoment c S + centeredSecondMoment c T := by
  simp [centeredSecondMoment]

private theorem moment_bind (c : ℚ) (S : Multiset ℚ) (f : ℚ → Multiset ℚ) :
    centeredSecondMoment c (S.bind f) =
      (S.map (fun a => centeredSecondMoment c (f a))).sum := by
  induction S using Multiset.induction_on with
  | empty => simp [centeredSecondMoment]
  | cons a S ih =>
    rw [Multiset.cons_bind, moment_add, Multiset.map_cons, Multiset.sum_cons, ih]

/-- The excess after replacing packets, with their multiplicities preserved. -/
theorem variance_excess_of_packet_replacement
    (k μ : ℕ) (S transverse : Multiset ℚ)
    (hμ : μ = 1296 + 90 * k)
    (hpacket : S + transverse.bind (packet 7) =
      fermatExponents + transverse.bind (packet (7 + k)))
    (hcount : transverse.card = 90)
    (hFermat : centeredSecondMoment 2 fermatExponents = 1296 * (5 / 21))
    (htransverse : centeredSecondMoment (3 / 2) transverse = 90 * (13 / 7) / 12)
    (hBernoulli : (transverse.map (fun a => bernoulliTwo (Int.fract (7 * a)))).sum = -1 / 13) :
    centeredSecondMoment 2 S / (μ : ℚ) - 5 / 21 =
      (k : ℚ) / (91 * (7 + (k : ℚ)) * (1296 + 90 * (k : ℚ))) := by
  have hmoment := congrArg (centeredSecondMoment 2) hpacket
  rw [moment_add, moment_add, moment_bind, moment_bind] at hmoment
  have hlinearSum :
      (transverse.map (fun a => (a - 3 / 2) ^ 2 + 1 / 12)).sum = 90 * (5 / 21) := by
    rw [Multiset.sum_map_add]
    change centeredSecondMoment (3 / 2) transverse +
      (transverse.map (Function.const ℚ (1 / 12 : ℚ))).sum = _
    rw [htransverse, Multiset.map_const, Multiset.sum_replicate, hcount]
    norm_num [nsmul_eq_mul]
  have hsum := congrArg (fun f : ℚ → ℚ => (transverse.map f).sum)
    (funext (packet_moment_difference k))
  simp only [Multiset.sum_map_sub, Multiset.sum_map_mul_left, hlinearSum, hBernoulli] at hsum
  have hexpr : centeredSecondMoment 2 S =
      centeredSecondMoment 2 fermatExponents +
        ((transverse.map fun a => centeredSecondMoment 2 (packet (7 + k) a)).sum -
          (transverse.map fun a => centeredSecondMoment 2 (packet 7 a)).sum) := by
    rw [← add_sub_assoc]
    exact eq_sub_of_add_eq hmoment
  rw [hexpr, hFermat, hsum, hμ]
  push_cast
  have hq : (7 + (k : ℚ)) ≠ 0 :=
    (add_pos_of_pos_of_nonneg (by decide) (Nat.cast_nonneg k)).ne'
  have hcount' : (1296 + 90 * (k : ℚ)) ≠ 0 :=
    (add_pos_of_pos_of_nonneg (by decide) (mul_nonneg (by decide) (Nat.cast_nonneg k))).ne'
  field_simp
  ring

end HertlingVariance
