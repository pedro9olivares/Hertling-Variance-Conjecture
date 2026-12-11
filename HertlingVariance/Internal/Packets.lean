module

public import HertlingVariance.SpectrumArithmetic
import HertlingVariance.Internal.RationalSums
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.NormNum

/-!
# The second moment and lower endpoint of spectral packets
-/

public section

namespace HertlingVariance

private theorem packet_moment (q : ℕ) (hq : 0 < q) (a : ℚ) :
    centeredSecondMoment 2 (packet q a) =
      (q : ℚ) * ((a - 3 / 2) ^ 2 + 1 / 12) +
        2 * (a - 3 / 2) * (1 / 2 - Int.fract (7 * a)) +
        ((1 / 2 - Int.fract (7 * a)) ^ 2 - 1 / 12) / q := by
  simp only [centeredSecondMoment, packet, Multiset.map_map]
  have rewriteSummand :
      ((fun t : ℚ => (t - 2) ^ 2) ∘
        (fun j : ℕ => a + ((j : ℚ) + (1 - Int.fract (7 * a))) / q)) =
        fun j : ℕ =>
          (a - 2 + (1 - Int.fract (7 * a)) / q + (1 / (q : ℚ)) * (j : ℚ)) ^ 2 := by
    funext j
    simp only [Function.comp_apply]
    ring
  rw [rewriteSummand, sum_range_affine_sq]
  have hq' : (q : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr (Nat.ne_of_gt hq)
  field_simp
  ring

/-- The difference of packet second moments at lengths seven and seven plus k. -/
theorem packet_moment_difference (k : ℕ) (a : ℚ) :
    centeredSecondMoment 2 (packet (7 + k) a) - centeredSecondMoment 2 (packet 7 a) =
      (k : ℚ) * ((a - 3 / 2) ^ 2 + 1 / 12) -
        (k : ℚ) / (7 * (7 + (k : ℚ))) * bernoulliTwo (Int.fract (7 * a)) := by
  rw [packet_moment (7 + k) (by omega), packet_moment 7 (by decide)]
  push_cast
  have hk : (7 + (k : ℚ)) ≠ 0 := (add_pos_of_pos_of_nonneg (by decide) (Nat.cast_nonneg k)).ne'
  unfold bernoulliTwo
  field_simp
  ring

private theorem below_packet {q : ℕ} (hq : 0 < q) {a t : ℚ} (ht : t ∈ packet q a) :
    a < t := by
  obtain ⟨j, _, rfl⟩ := Multiset.mem_map.mp ht
  exact lt_add_of_pos_right _ (div_pos
    (add_pos_of_nonneg_of_pos (Nat.cast_nonneg j) (sub_pos.mpr (Int.fract_lt_one _)))
    (Nat.cast_pos.mpr hq))

private theorem below_packets {l : ℚ} {q : ℕ} {S : Multiset ℚ}
    (hq : 0 < q) (hS : ∀ a ∈ S, l ≤ a) {t : ℚ} (ht : t ∈ S.bind (packet q)) : l < t := by
  obtain ⟨a, ha, hat⟩ := Multiset.mem_bind.mp ht
  exact (hS a ha).trans_lt (below_packet hq hat)

/-- Replacing packets strictly above the lower endpoint preserves that endpoint. -/
theorem isLeast_of_packet_replacement {k : ℕ} {l : ℚ} {S transverse base : Multiset ℚ}
    (hl : IsLeast {a | a ∈ base} l) (htransverse : ∀ a ∈ transverse, l ≤ a)
    (h : S + transverse.bind (packet 7) = base + transverse.bind (packet (7 + k))) :
    IsLeast {a | a ∈ S} l := by
  have old {t : ℚ} (ht : t ∈ transverse.bind (packet 7)) : l < t :=
    below_packets (by decide) htransverse ht
  have new {t : ℚ} (ht : t ∈ transverse.bind (packet (7 + k))) : l < t :=
    below_packets (by omega) htransverse ht
  constructor
  · have hmem : l ∈ base + transverse.bind (packet (7 + k)) :=
      Multiset.mem_add.mpr (Or.inl hl.1)
    rw [← h] at hmem
    exact (Multiset.mem_add.mp hmem).resolve_right (fun hn => (lt_irrefl l) (old hn))
  · intro t ht
    have hmem : t ∈ S + transverse.bind (packet 7) :=
      Multiset.mem_add.mpr (Or.inl ht)
    rw [h] at hmem
    rcases Multiset.mem_add.mp hmem with hb | hn
    · exact hl.2 hb
    · exact (new hn).le

/-- Reflection of a symmetric multiset carries its minimum to its maximum. -/
theorem isGreatest_of_symmetric {S : Multiset ℚ} {n l : ℚ}
    (hl : IsLeast {a | a ∈ S} l) (hsym : S.map (fun a => n - a) = S) :
    IsGreatest {a | a ∈ S} (n - l) := by
  have reflect {a : ℚ} (ha : a ∈ S) : n - a ∈ S := by
    rw [← hsym]
    exact Multiset.mem_map_of_mem (fun t => n - t) ha
  exact ⟨reflect hl.1, fun _ ha => le_sub_comm.mp (hl.2 (reflect ha))⟩

end HertlingVariance
