import MatchingFrozenData
import MatchingInputCaps

noncomputable section
open scoped BigOperators
namespace HopfSpec.FrozenMatching
open LeftArc.WeightedBatch

def weightTicks (q : Row) : ℕ := absTicks packedWeights[q.val/4]!

def rawRowTicks (q : Row) : ℕ :=
  ∑ i : Fin 352, ∑ k : Fin 4, absTicks (wordAt q (sourceRow i k))*radiusCapNat i k

theorem abs_entry_real (q j : Row) :
    |(entry q j : ℝ)| = (absTicks (wordAt q j) : ℝ)/(2:ℝ)^1074 := by
  unfold entry rationalWord
  split <;> push_cast <;> simp [abs_div]

theorem real_rowWeight (q : Row) : (rowWeight q : ℝ) = (weightTicks q : ℝ)/(2:ℝ)^1074 := by
  have u := weightWord_unsigned (⟨q.val/4, by omega⟩ : Fin 677)
  change packedWeights[q.val / 4]! < 2^63 at u
  unfold rowWeight nodeWeight rationalWord weightTicks
  simp only [u,if_true,Rat.cast_div,Rat.cast_natCast,Rat.cast_pow,Rat.cast_ofNat]

private theorem rowCost_ticks (q : Row) :
      rowCost (fun a b => (entry a b : ℝ)) q ≤
        (rawRowTicks q : ℝ)/((2:ℝ)^1074*2^210) := by
    unfold rowCost rawRowTicks
    push_cast
    simp only [Finset.sum_div]
    apply Finset.sum_le_sum
    intro i _
    apply Finset.sum_le_sum
    intro k _
    rw [abs_entry_real]
    calc
      _ ≤ (absTicks (wordAt q (sourceRow i k)):ℝ)/2^1074*((radiusCapNat i k:ℝ)/2^210) :=
        mul_le_mul_of_nonneg_left (radius_le_capNat i k) (by positivity)
      _ = _ := by ring
 
/-- An integer row comparison suffices for the physical, unmodified frozen matrix. -/
theorem raw_rowCost_le (q : Row)
    (check : 1000*rawRowTicks q ≤ 223*weightTicks q*2^210) :
    rowCost (fun a b => (entry a b : ℝ)) q ≤ cap (fun a => (rowWeight a : ℝ)) q := by
  have castcheck : 1000*(rawRowTicks q:ℝ) ≤ 223*(weightTicks q:ℝ)*(2:ℝ)^210 := by
    exact_mod_cast check
  apply (rowCost_ticks q).trans
  rw [cap,real_rowWeight, div_le_iff₀ (by positivity : (0:ℝ)<2^1074*2^210)]
  calc
    (rawRowTicks q:ℝ) ≤ 223*(weightTicks q:ℝ)*(2:ℝ)^210/1000 := by linarith only [castcheck]
    _ = _ := by ring

#print axioms raw_rowCost_le

theorem raw_rowCost_sharp_le (q : Row)
    (check : 100000*rawRowTicks q ≤ 22207*weightTicks q*2^210) :
    rowCost (fun a b => (entry a b : ℝ)) q ≤ (22207/100000)*(rowWeight q : ℝ) := by
  have castcheck : 100000*(rawRowTicks q:ℝ) ≤ 22207*(weightTicks q:ℝ)*(2:ℝ)^210 := by
    exact_mod_cast check
  apply (rowCost_ticks q).trans
  rw [real_rowWeight, div_le_iff₀ (by positivity : (0:ℝ)<2^1074*2^210)]
  calc
    (rawRowTicks q:ℝ) ≤ 22207*(weightTicks q:ℝ)*(2:ℝ)^210/100000 := by linarith only [castcheck]
    _ = _ := by ring

theorem raw_sharp_first_batch
    (checks : ∀ q, 100000*rawRowTicks q ≤ 22207*weightTicks q*2^210) :
    ∃ U : NodeEvolution, NodeFlow baseField U ∧ ∀ q,
      |Matrix.mulVec (fun a b : Row => (entry a b : ℝ)) (embed (jump U)) q| /
        (rowWeight q : ℝ) ≤ 22207/100000 := by
  obtain ⟨U,hU,_,hd⟩ := LeftArc.calibrated_quarter_jumps
  refine ⟨U,hU,fun q => (div_le_iff₀ (by exact_mod_cast rowWeight_pos q)).mpr ?_⟩
  exact (propagated_le hd (fun a b => (entry a b : ℝ)) q).trans (raw_rowCost_sharp_le q (checks q))

#print axioms raw_rowCost_sharp_le
#print axioms raw_sharp_first_batch
end HopfSpec.FrozenMatching
