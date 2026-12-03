import Round2rSection
import Round2rColdMarker

noncomputable section
open Metric Set Filter
open scoped Topology
namespace HopfSpec.MixedReport
open LeftArc.WeightedBatch

theorem matched_front (matched : HasMatchedOrbit) :
    ∃ W : ℝ → ProfilePoint, (∀ t, HasDerivAt W (profileField leftParam (W t)) t) ∧
      Tendsto W atBot (𝓝 burntPoint) ∧ Tendsto W atTop (𝓝 freshPoint) ∧ W 0 0=marker ∧
      deriv (fun x => W x 0) 0 ∈ Icc (3:ℝ) 4 ∧ (∀ x>0, marker<W x 0) ∧
      isFront (fun _ x => liftProfilePoint (W x)) id ∧
      ∀ t, frontSpeed (fun _ x => liftProfilePoint (W x)) id t=1 := by
  obtain ⟨_,_,z,W,_,hz,_,_,_,dw,left,right,phase,mesh,cold⟩ := matched
  have closed := ball_subset_closedBall hz
  have first (t : ℝ) (ht : t∈Ioc 0 1) : marker<W t 0 := marker_first_unit closed dw phase mesh ht
  have later := cold_marker_right dw (first 1 ⟨by norm_num,le_rfl⟩) cold
  have above (x : ℝ) (hx : 0<x) : marker<W x 0 := by
    by_cases h : x≤1
    · exact first x ⟨hx,h⟩
    · exact later x (le_of_lt (lt_of_not_ge h))
  have node := mesh (672 : Fin 677)
  change W ((672:ℝ)/4-168)=_ at node
  norm_num [physicalNodes] at node
  have slope := marker_slope_of_node closed (dw 0) node
  refine ⟨W,dw,left,right,phase,slope,above,⟨differentiable_id,?_⟩,?_⟩
  · intro t
    simp only [id_eq,sub_self]
    refine ⟨phase,?_,?_⟩
    · change deriv (fun x => W x 0) 0≠0
      linarith only [slope.1]
    · intro x eqn
      change W x 0=marker at eqn
      exact le_of_not_gt (fun hx => (above x hx).ne' eqn)
  · intro t
    simp [frontSpeed,liftProfilePoint,phase]
end HopfSpec.MixedReport
