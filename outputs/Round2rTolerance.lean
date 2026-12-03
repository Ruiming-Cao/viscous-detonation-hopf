import Round2qBudget

noncomputable section
open scoped BigOperators
namespace HopfSpec.MixedReport.LastRow
open FrozenMatching LeftArc.WeightedBatch

/-- Rescale the absolute input uncertainty while retaining the signed midpoint. -/
private theorem scaled_mid_error (H : SegmentEndpoints) (p : NodeArray) (q : Row) (s : ℝ)
    (h : ∀ j k, |H (fourArc j) (p (fourArc j).castSucc) k-p (fourArc j).succ k-(mid j k : ℝ)|
      ≤ s*(1/10^20)) :
    |fourJumpAction H p q - (midAction q : ℝ)| ≤ s*(radius q : ℝ) := by
  unfold fourJumpAction midAction radius
  push_cast
  rw [←sub_div,abs_div,abs_of_pos (show 0<(rowWeight q:ℝ) by exact_mod_cast rowWeight_pos q),
      ←mul_div_assoc]
  apply div_le_div_of_nonneg_right _ (by exact_mod_cast (rowWeight_pos q).le)
  rw [←Finset.sum_sub_distrib]
  simp only [Finset.mul_sum]
  apply (Finset.abs_sum_le_sum_abs _ _).trans
  apply Finset.sum_le_sum
  intro j _
  rw [←Finset.sum_sub_distrib]
  apply (Finset.abs_sum_le_sum_abs _ _).trans
  apply Finset.sum_le_sum
  intro k _
  change |(termQ q j k : ℝ)*_-(termQ q j k : ℝ)*_| ≤ _
  rw [←mul_sub,abs_mul]
  simpa only [mul_left_comm] using mul_le_mul_of_nonneg_left (h j k) (abs_nonneg (termQ q j k : ℝ))

theorem scaled_center (H : SegmentEndpoints) (p : NodeArray) {s : ℝ} (hs : 1≤s)
    (h : ∀ j k, |H (fourArc j) (p (fourArc j).castSucc) k-p (fourArc j).succ k-(mid j k : ℝ)|
      ≤ s*(1/10^20)) (q : Row) (g : good q) :
    |fourJumpAction (recenteredEndpoints H) p q| < s*(3/1000) := by
  have he := scaled_mid_error H p q s h
  have v : ((|midAction q-shiftAction q| + radius q : ℚ) : ℝ) < ((3/1000 : ℚ) : ℝ) := by
    unfold good at g
    exact_mod_cast g
  push_cast at v
  have hv := mul_lt_mul_of_pos_left v (show 0<s by linarith)
  have hs' := mul_le_mul_of_nonneg_right hs (abs_nonneg ((midAction q : ℝ) - (shiftAction q : ℝ)))
  rw [four_action_recentered,←cast_shift]
  calc
    _ = |(fourJumpAction H p q - (midAction q : ℝ)) + ((midAction q : ℝ) - (shiftAction q : ℝ))| := by congr 1; ring
    _ ≤ _ := abs_add_le _ _
    _ < _ := by linarith only [he,hv,hs']

theorem scaled_center_norm (H : SegmentEndpoints) (p : NodeArray) {s : ℝ} (hs : 1≤s)
    (h : ∀ j k, |H (fourArc j) (p (fourArc j).castSucc) k-p (fourArc j).succ k-(mid j k : ℝ)|
      ≤ s*(1/10^20)) (rows : ∀ q, good q) :
    ‖fourJumpAction (recenteredEndpoints H) p‖ ≤ s*(3/1000) :=
  (pi_norm_le_iff_of_nonneg (mul_nonneg (by linarith) (by norm_num))).mpr
    (fun q => (scaled_center H p hs h q (rows q)).le)

theorem hundredfold_budget (a : ℝ) :
    (100 : ℝ)*(1/10^20) = 1/10^18 ∧
    (100*(3/1000)+a < 409927979/10^9 ↔ a < 109927979/10^9) := by
  constructor
  · norm_num
  · constructor <;> intro h <;> linarith
end HopfSpec.MixedReport.LastRow
