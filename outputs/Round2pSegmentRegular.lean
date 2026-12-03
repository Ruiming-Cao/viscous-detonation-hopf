import Round2nSystem

noncomputable section
namespace HopfSpec.MixedReport
open Set Metric PhysicalMatching FrozenMatching

/-- Every coordinate block of a normalized closed-ball input lies in its frozen entrance. -/
theorem node_in_entrance {z : RowArray} (hz : z∈closedBall 0 1) (i : Fin 677) :
    ‖nodes z i-TransitionMatching.archivedCenters i‖ ≤ (nodeWeight i:ℝ) := by
  have b : ‖z‖ ≤ 1 := by simpa only [mem_closedBall,dist_zero_right] using hz
  have h := (Rat.cast_pos (K:=ℝ)).mpr (nodeWeight_pos i)
  apply (pi_norm_le_iff_of_nonneg h.le).mpr
  intro k
  change |(TransitionMatching.archivedCenters i k+(nodeWeight i:ℝ)*z (nodeRow i k))-
    TransitionMatching.archivedCenters i k| ≤ _
  rw [add_sub_cancel_left,abs_mul,abs_of_pos h]
  simpa using mul_le_mul_of_nonneg_left ((norm_le_pi_norm z (nodeRow i k)).trans b) h.le

/-- The actual quarter endpoint is differentiable in an ambient neighborhood sense,
including initial points lying on the boundary of their frozen entrance. -/
theorem first672_regular {z : RowArray} (hz : z∈closedBall 0 1) (i : Fin 676) (hi : i.val<672) :
    DifferentiableAt ℝ endpoint (nodes z i.castSucc) := by
  let k : Fin 672 := ⟨i.val,hi⟩
  have h := node_in_entrance hz i.castSucc
  obtain ⟨_,V,_,d,_⟩ := PhysicalFlow.all_quarters_derivative k h
  exact (d endpointTime (by constructor <;> norm_num)).differentiableAt

/-- For a family equal to the physical endpoint on the prefix, only the four
remaining maps need separate regularity. -/
theorem segments_regular_of_last_four (H : SegmentEndpoints)
    (head : ∀ i : Fin 676, i.val<672 → H i=endpoint)
    (tail : ∀ z∈ball (0:RowArray) 1, ∀ (i : Fin 676), ((672 : ℕ) ≤ i.val) →
      DifferentiableAt ℝ (H i) (nodes z i.castSucc)) :
    ∀ z∈ball (0:RowArray) 1, ∀ i : Fin 676, DifferentiableAt ℝ (H i) (nodes z i.castSucc) := by
  intro z hz i
  by_cases hi : i.val<672
  · rw [head i hi]; exact first672_regular (ball_subset_closedBall hz) i hi
  · exact tail z hz i (le_of_not_gt hi)

#print axioms first672_regular
#print axioms segments_regular_of_last_four
end HopfSpec.MixedReport
