import Round2qPhysical

noncomputable section
open Metric
open scoped Topology
namespace HopfSpec.MixedReport
open LeftArc.WeightedBatch

/-- The volume coordinate crosses its phase section with positive spatial slope. -/
theorem marker_slope_of_node {z : RowArray} (hz : z∈closedBall 0 1) {W : ℝ → ProfilePoint}
    (dw : HasDerivAt W (profileField leftParam (W 0)) 0)
    (node : W 0=burntPoint+nodes z 672) :
    deriv (fun t => W t 0) 0 ∈ Set.Icc (3:ℝ) 4 := by
  have h := node_in_entrance hz (TransitionNodes.globalNode 320)
  rw [TransitionMatching.archived_new] at h
  have box : QuadraticZeroSection.inBox 320 (nodes z 672) := h
  rw [(hasDerivAt_pi.mp dw 0).deriv,node]
  exact QuadraticZeroSection.terminal_transversality box

theorem matched_marker_slope (h : HasMatchedOrbit) :
    ∃ W : ℝ → ProfilePoint, (∀ t, HasDerivAt W (profileField leftParam (W t)) t) ∧
      Filter.Tendsto W Filter.atBot (𝓝 burntPoint) ∧ Filter.Tendsto W Filter.atTop (𝓝 freshPoint) ∧
      W 0 0=marker ∧ deriv (fun t => W t 0) 0 ∈ Set.Icc (3:ℝ) 4 := by
  obtain ⟨_,_,z,W,_,hz,_,_,_,dw,left,right,phase,mesh,_⟩ := h
  have node := mesh (672 : Fin 677)
  change W ((672:ℝ)/4-168)=_ at node
  norm_num [physicalNodes] at node
  exact ⟨W,dw,left,right,phase,marker_slope_of_node (ball_subset_closedBall hz) (dw 0) node⟩
end HopfSpec.MixedReport
