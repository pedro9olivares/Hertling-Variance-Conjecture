module

public import HertlingVariance.SpectrumArithmetic
public import Mathlib.Data.Fin.VecNotation
import Mathlib.Tactic.NormNum

/-!
# The spectrum of the transverse weighted model

The weight numerators are indexed with their multiplicities. Modulo thirteen,
adjoining a single degree-zero term gives seven full sets of residues.
-/

@[expose] public section

namespace HertlingVariance

/-- Weights of the transverse principal part, with denominator 91. -/
def transverseWeights : Fin 3 → ℕ := ![25, 16, 11]

/-- The lengths of the geometric factors of its weighted spectrum. -/
def transverseLengths : Fin 3 → ℕ := ![3, 5, 6]

/-- The integer numerators of the weighted transverse exponents. -/
def transverseDegrees : List ℕ := weightedDegrees transverseWeights transverseLengths

/-- The explicit multiset of weighted transverse exponents. -/
def transverseExponents : Multiset ℚ :=
  (transverseDegrees.map (fun d : ℕ => (d : ℚ) / 91) : List ℚ)

/-- The transverse exponents' phase numerators modulo thirteen. -/
def transverseResidues : Multiset ℕ :=
  (transverseDegrees.map (· % 13) : List ℕ)

theorem transverseResidues_add_zero :
    transverseResidues + {0} = 7 • Multiset.range 13 := by
  decide

theorem transverseExponents_card : transverseExponents.card = 90 := by
  decide

private theorem fract_transverseDegree (d : ℕ) :
    Int.fract (7 * ((d : ℚ) / 91)) = ((d % 13 : ℕ) : ℚ) / 13 := by
  rw [show (7 : ℚ) * ((d : ℚ) / 91) = (d : ℚ) / 13 by ring]
  exact Int.fract_div_natCast_eq_div_natCast_mod

private theorem regularBernoulliSum :
    ((Multiset.range 13).map (fun j : ℕ => bernoulliTwo ((j : ℚ) / 13))).sum =
      1 / 78 := by
  decide +kernel

theorem transverseBernoulliSum :
    (transverseExponents.map (fun a => bernoulliTwo (Int.fract (7 * a)))).sum =
      -1 / 13 := by
  let B (j : ℕ) : ℚ := bernoulliTwo ((j : ℚ) / 13)
  have hsum := congrArg (fun s : Multiset ℕ => (s.map B).sum) transverseResidues_add_zero
  simp only [Multiset.map_add, Multiset.map_singleton, Multiset.sum_add, Multiset.sum_singleton,
    Multiset.map_nsmul, Multiset.sum_nsmul] at hsum
  have hz : B 0 = 1 / 6 := by norm_num [B, bernoulliTwo]
  rw [hz, regularBernoulliSum] at hsum
  have h : (transverseExponents.map (fun a => bernoulliTwo (Int.fract (7 * a)))).sum =
      (transverseResidues.map B).sum := by
    unfold transverseExponents transverseResidues
    simp only [Multiset.map_coe, List.map_map, Function.comp_def, fract_transverseDegree, B]
  rw [h]
  calc
    (transverseResidues.map B).sum = 7 • (1 / 78 : ℚ) - 1 / 6 :=
      eq_sub_of_add_eq hsum
    _ = -1 / 13 := by norm_num [nsmul_eq_mul]

end HertlingVariance
