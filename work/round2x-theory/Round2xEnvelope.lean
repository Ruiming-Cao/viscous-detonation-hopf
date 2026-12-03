import Round2uFrozenCoeff

open scoped BigOperators
namespace HopfSpec.MixedReport.FrozenRows.Envelope

/-- An off-diagonal block may share one absolute-entry envelope M and one
weighted column-sum envelope S. All weights except the output radius are in b. -/
theorem unsigned_block {ι : Type*} (R : Finset ι) (a b : ι → ℚ) {M S W δ : ℚ}
    (hM : 0 ≤ M) (ha : ∀ r∈R, |a r| ≤ M) (hb : ∑ r∈R, |b r| ≤ S)
    (hW : 0 < W) (check : M*S ≤ δ*W) :
    |-(∑ r∈R, a r*b r)/W| ≤ δ := by
  rw [abs_div,abs_neg,abs_of_pos hW,div_le_iff₀ hW]
  calc
    _ ≤ ∑ r∈R, |a r*b r| := Finset.abs_sum_le_sum_abs _ _
    _ ≤ ∑ r∈R, M*|b r| := Finset.sum_le_sum fun i hi => by
      rw [abs_mul]; exact mul_le_mul_of_nonneg_right (ha i hi) (abs_nonneg _)
    _ = M * ∑ r∈R, |b r| := (Finset.mul_sum ..).symm
    _ ≤ δ*W := (mul_le_mul_of_nonneg_left hb hM).trans check

/-- The uniform per-column budget selected by the coverage experiment. -/
theorem row_budget {q : LeftArc.WeightedBatch.Row}
    (h : ∀ j, |coeff q j| ≤ 1/100000) :
    ∑ j, |coeff q j| ≤ 1/25 := by
  calc
    _ ≤ ∑ _j : LeftArc.WeightedBatch.Row, (1/100000:ℚ) := Finset.sum_le_sum (fun j _ => h j)
    _ ≤ _ := by simp; norm_num

/-- A per-row adaptive set may spend 0.037 on unsigned tiles; the signed
remainder is budgeted column by column. -/
theorem row_budget_split (q : LeftArc.WeightedBatch.Row) (s : Finset LeftArc.WeightedBatch.Row)
    (small : (∑ j∈s, |coeff q j|) ≤ 37/1000)
    (signed : ∀ j∉s, |coeff q j| ≤ 1/1000000) :
    ∑ j, |coeff q j| ≤ 1/25 := by
  have col (j : LeftArc.WeightedBatch.Row) :
      |coeff q j| ≤ (if j∈s then |coeff q j| else 0)+1/1000000 := by
    by_cases h : j∈s
    · simp [h]
    · simpa [h] using signed j h
  have h := Finset.sum_le_sum (fun j (_ : j∈Finset.univ) => col j)
  rw [Finset.sum_add_distrib] at h
  simp only [Finset.sum_ite_mem,Finset.univ_inter,Finset.sum_const,Finset.card_univ,Fintype.card_fin] at h
  norm_num at h
  linarith only [h,small]

#print axioms row_budget_split
#print axioms unsigned_block
#print axioms row_budget
end HopfSpec.MixedReport.FrozenRows.Envelope
