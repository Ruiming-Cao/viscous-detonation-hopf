import Round2uBoundary
import Round2uFrozenSparse
import Round2qMatrixNorm

noncomputable section
namespace HopfSpec.MixedReport.FrozenRows
open FrozenMatching LeftArc.WeightedBatch
open scoped BigOperators

/-- Every matrix entry of the full normalized frozen defect, with its original signs. -/
theorem fullTrialDefect_single (q j : Row) :
    fullTrialDefect (Pi.single j 1) q = (coeff q j : ℝ) := by
  have hj := jumps_single q j
  have hb := boundary_single q j
  have hl := left_single q j
  simp only [fullTrialDefect,Pi.sub_apply,hb,hl]
  change _ = (((if q=j then 1 else 0) -
    (srcVal q (node j) (axis j) - prevVal q (node j) (axis j) +
     right q (node j) (axis j) + left q (node j) (axis j)) *
     nodeWeight (node j) / rowWeight q : ℚ) : ℝ)
  push_cast at hj ⊢
  have diag : (Pi.single j (1:ℝ) : RowArray) q = if q=j then 1 else 0 := by
    simp [Pi.single_apply]
  rw [diag, eq_sub_of_add_eq hj]
  split_ifs <;> push_cast <;> ring

#print axioms fullTrialDefect_single

theorem frozen_row_norm_of_rat {α : ℚ}
    (rows : ∀ q : Row, ∑ j : Row, |coeff q j| ≤ α) (d : RowArray) :
    ‖fullTrialDefect d‖ ≤ (α : ℝ)*‖d‖ := by
  apply frozen_row_norm _ d
  intro q
  simp only [fullTrialDefect_single]
  exact_mod_cast rows q

#print axioms frozen_row_norm_of_rat
end HopfSpec.MixedReport.FrozenRows
