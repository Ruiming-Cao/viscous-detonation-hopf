import Round2rSecants

noncomputable section
namespace HopfSpec.MixedReport
open Set Metric PhysicalMatching FrozenMatching LeftArc.WeightedBatch
open private expand from Round2hMatching

/-- One of the sixteen input columns, before dividing by the output weight.
The four endpoint components contribute with their actual signs. -/
def fourColumn (z : RowArray) (q : Row) (j l : Fin 4) : ℝ :=
  (nodeWeight (fourArc j).castSucc:ℝ) *
    ∑ k : Fin 4, (entry q (segmentRow (fourArc j) k):ℝ) *
      ((fderiv ℝ (physicalEndpoints (fourArc j)) (nodes z (fourArc j).castSucc)
        (axis l)) k - finalBlock j k l)

def fourAbsRow (z : RowArray) (q : Row) : ℝ :=
  (∑ j : Fin 4, ∑ l : Fin 4, |fourColumn z q j l|)/(rowWeight q:ℝ)

theorem four_derivative_expansion (z d : RowArray) (q : Row) :
    fourDerivativeError z d q =
      (∑ j : Fin 4, ∑ l : Fin 4, fourColumn z q j l * d (nodeRow (fourArc j).castSucc l)) /
        (rowWeight q:ℝ) := by
  unfold fourDerivativeError
  apply congrArg (fun v : ℝ => v/(rowWeight q:ℝ))
  apply Finset.sum_congr rfl; intro j _
  let i := (fourArc j).castSucc
  let F := fderiv ℝ (physicalEndpoints (fourArc j)) (nodes z i)
  let B := finalBlock j
  let v := displacement d i
  have err (k : Fin 4) : F v k - B.mulVec v k =
      ∑ l, (F (axis l) k-B k l)*v l := by
    rw [expand]
    simp only [Matrix.mulVec,dotProduct,sub_mul,Finset.sum_sub_distrib]
  change (∑ k, (entry q (segmentRow (fourArc j) k):ℝ)*(F v k-B.mulVec v k))=_
  simp_rw [err,Finset.mul_sum]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl; intro l _
  simp only [fourColumn,Finset.mul_sum,Finset.sum_mul]
  apply Finset.sum_congr rfl; intro k _
  change _ = (nodeWeight i:ℝ)*((entry q (segmentRow (fourArc j) k):ℝ)*(F (axis l) k-B k l))*
    d (nodeRow i l)
  dsimp only [v,displacement]
  ring

theorem four_pointwise_of_rows {β : ℝ} (hb : 0≤β) (z : RowArray)
    (rows : ∀ q : Row, fourAbsRow z q≤β) (d : RowArray) :
    ‖fourDerivativeError z d‖≤β*‖d‖ := by
  apply (pi_norm_le_iff_of_nonneg (mul_nonneg hb (norm_nonneg _))).mpr
  intro q
  change |fourDerivativeError z d q|≤_
  have w : (0:ℝ)<rowWeight q := Rat.cast_pos.mpr (rowWeight_pos q)
  have rq := (div_le_iff₀ w).mp (rows q)
  rw [four_derivative_expansion,abs_div,abs_of_pos w]
  apply (div_le_iff₀ w).mpr
  calc
    _ ≤ ∑ j : Fin 4, |∑ l : Fin 4, fourColumn z q j l*d (nodeRow (fourArc j).castSucc l)| :=
      Finset.abs_sum_le_sum_abs _ _
    _ ≤ ∑ j : Fin 4, ∑ l : Fin 4, |fourColumn z q j l| *‖d‖ := by
      apply Finset.sum_le_sum; intro j _
      apply (Finset.abs_sum_le_sum_abs _ _).trans
      apply Finset.sum_le_sum; intro l _
      rw [abs_mul]
      exact mul_le_mul_of_nonneg_left (norm_le_pi_norm d _) (abs_nonneg _)
    _ = (∑ j : Fin 4, ∑ l : Fin 4, |fourColumn z q j l|)*‖d‖ := by simp only [Finset.sum_mul]
    _ ≤ _ := by linarith only [mul_le_mul_of_nonneg_right rq (norm_nonneg d)]

theorem four_secant_of_rows {β : ℝ} (hb : 0≤β)
    (rows : ∀ z∈closedBall (0:RowArray) 1, ∀ q : Row, fourAbsRow z q≤β)
    {x y : RowArray} (hx : x∈closedBall 0 1) (hy : y∈closedBall 0 1) :
    ‖fourBlockError physicalEndpoints x y‖≤β*‖y-x‖ :=
  four_secant_of_pointwise hb (fun z hz => four_pointwise_of_rows hb z (rows z hz)) hx hy

#print axioms four_derivative_expansion
#print axioms four_secant_of_rows
end HopfSpec.MixedReport
