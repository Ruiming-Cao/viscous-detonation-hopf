import Round2pLeftNode

noncomputable section
namespace HopfSpec.LeftFrame
open Set Metric FrozenMatching MixedReport

theorem first_node_differentiable (z : RowArray) :
    DifferentiableAt ℝ (fun w => nodes w 0) z := by
  apply differentiableAt_pi.mpr
  intro j
  change DifferentiableAt ℝ (fun w : RowArray =>
    TransitionMatching.archivedCenters 0 j+(nodeWeight 0:ℝ)*w (nodeRow 0 j)) z
  exact (differentiableAt_const _).add ((differentiableAt_const _).mul
    (ContinuousLinearMap.proj (nodeRow 0 j) : RowArray →L[ℝ] ℝ).differentiableAt)

/-- Ambient differentiability already holds at every point of the closed ball. -/
theorem left_graph_differentiable {b X} (fr : Frame b X) {z : RowArray}
    (hz : z ∈ closedBall 0 1) :
    DifferentiableAt ℝ (fun w => graphRows b X frozenLeft (nodes w 0)) z := by
  have hp := (enlarged_labels_fit fr.1.1 (first_node_left_labels fr.1.1 hz)).1
  have proof := (graphRows_hasFDerivAt fr frozenLeft hp).differentiableAt.comp z (first_node_differentiable z)
  exact proof

theorem left_graph_differentiable_open {b X} (fr : Frame b X) {z : RowArray}
    (hz : z ∈ ball 0 1) :
    DifferentiableAt ℝ (fun w => graphRows b X frozenLeft (nodes w 0)) z :=
  left_graph_differentiable fr (ball_subset_closedBall hz)

#print axioms left_graph_differentiable
#print axioms left_graph_differentiable_open
end HopfSpec.LeftFrame
