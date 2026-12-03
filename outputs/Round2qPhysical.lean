import Round2qOrbit
import Round2qTrial
import Round2qFlowLast

noncomputable section
namespace HopfSpec.MixedReport
open Set Filter Metric LeftFrame PhysicalMatching FrozenMatching LeftArc.WeightedBatch
open scoped Topology

/-- The hot prefix uses its previously certified map. The four remaining segments
use the positive-volume flow, which also solves the equation across ignition. -/
def physicalEndpoints (i : Fin 676) : ProfilePoint → ProfilePoint :=
  if i.val<672 then endpoint else VolumeFlow.trajectory (1/4)

theorem right_valid {z : RowArray} (hz : z∈closedBall 0 1) (i : Fin 676) (hi : (672 : ℕ) ≤ i.val) :
    VolumeFlow.Valid (nodes z i.castSucc) (fun t => VolumeFlow.trajectory t (nodes z i.castSucc)) := by
  let j : Fin 4 := ⟨i.val-672,by omega⟩
  let n := VolumeFlow.tailNode j
  have idx : TransitionNodes.globalNode n=i.castSucc := by
    apply Fin.ext
    change 352+(320+(i.val-672))=i.val
    omega
  have h := node_in_entrance hz i.castSucc
  rw [←idx,TransitionMatching.archived_new] at h
  rw [←idx]
  exact VolumeFlow.last_four_valid j h

theorem right_connects {z : RowArray} (hz : z∈closedBall 0 1) (i : Fin 676) (hi : (672 : ℕ) ≤ i.val) :
    quarterConnects (nodes z i.castSucc) (physicalEndpoints i (nodes z i.castSucc)) := by
  have h := right_valid hz i hi
  refine ⟨fun t => VolumeFlow.trajectory t (nodes z i.castSucc),h.1,?_,h.2.1⟩
  simp only [physicalEndpoints,if_neg (not_lt.mpr hi)]

def HasMatchedOrbit : Prop :=
    ∃ (b : SaddleBlocks) (X : ℝ → CutoffPoint → ProfilePoint) (z : RowArray) (W : ℝ → ProfilePoint),
      Frame b X ∧ z∈ball 0 1 ∧ systemConditions b X (recenteredEndpoints physicalEndpoints) z ∧
      Function.Bijective (fderiv ℝ (systemResidual b X (recenteredEndpoints physicalEndpoints)) z) ∧
      (∀ y ∈ closedBall (0:RowArray) 1,
        systemConditions b X (recenteredEndpoints physicalEndpoints) y → y=z) ∧
      (∀ t, HasDerivAt W (profileField leftParam (W t)) t) ∧
      Tendsto W atBot (𝓝 burntPoint) ∧ Tendsto W atTop (𝓝 freshPoint) ∧ W 0 0=marker ∧
      (∀ i : Fin 677, W (i.val/4-168)=burntPoint+physicalNodes (nodes z) i) ∧
      ∀ t≥1, W t 1 ≤ ignitionTemp

/-- All flow maps, their domains, the shifted terminal node and the actual ODE
are fixed here. Only certified numerical budget hypotheses remain. -/
theorem orbit_of_budgets
    (reports : ∀ j : Fin 164, centerAt (batchIndex 43 (by decide) j) ∧
      derivativeAt (batchIndex 43 (by decide) j))
    {B α β : ℝ} (hk : 0≤α+β)
    (center : ‖fourJumpAction (recenteredEndpoints physicalEndpoints) (nodes 0)‖≤B)
    (frozen : ∀ d, ‖fullTrialDefect d‖≤α*‖d‖)
    (variation : ∀ x∈closedBall (0:RowArray) 1, ∀ y∈closedBall (0:RowArray) 1,
      ‖fourBlockError physicalEndpoints x y‖≤β*‖y-x‖)
    (room : B+(α+β)<409927979/10^9) :
    HasMatchedOrbit := by
  obtain ⟨b,X,fr⟩ := exact_frame
  have hd (i : Fin 676) (hi : i.val<672) : recenteredEndpoints physicalEndpoints i=endpoint := by
    have ne : i ≠ 675 := by intro e; subst i; exact (by decide : ¬(675:Fin 676).val<672) hi
    funext x
    simp [recenteredEndpoints,physicalEndpoints,ne,hi]
  have reg (z : RowArray) (hz : z∈ball 0 1) (i : Fin 676) (hi : (672 : ℕ) ≤ i.val) :
      DifferentiableAt ℝ (recenteredEndpoints physicalEndpoints i) (nodes z i.castSucc) := by
    obtain ⟨_,V,_,diff,_⟩ := VolumeFlow.open_derivative ⟨_,right_valid (ball_subset_closedBall hz) i hi⟩
    have d := (diff (1/4) (by norm_num)).differentiableAt
    by_cases h : i=675
    · have e : recenteredEndpoints physicalEndpoints i =
          fun x => VolumeFlow.trajectory (1/4) x-terminalShift := by
        funext x; simp only [recenteredEndpoints,if_pos h,physicalEndpoints,if_neg (not_lt.mpr hi)]
      rw [e]; exact d.sub_const terminalShift
    · have e : recenteredEndpoints physicalEndpoints i = VolumeFlow.trajectory (1/4) := by
        funext x; simp only [recenteredEndpoints,if_neg h,physicalEndpoints,if_neg (not_lt.mpr hi)]
      rw [e]; exact d
  obtain ⟨z,hz,conditions,jac,unique⟩ := matching_from_last_four reports fr _ hd reg hk center room
    (fun x hx y hy => by
      have inc : fourJumpAction (recenteredEndpoints physicalEndpoints) (nodes y)-
          fourJumpAction (recenteredEndpoints physicalEndpoints) (nodes x)=
          fourJumpAction physicalEndpoints (nodes y)-fourJumpAction physicalEndpoints (nodes x) :=
        funext (four_increment_recentered physicalEndpoints (nodes x) (nodes y))
      rw [inc]
      exact final_step_bound physicalEndpoints frozen variation hx hy)
  have hzc := ball_subset_closedBall hz
  obtain ⟨W,w⟩ := orbit_of_recentered_match fr hzc conditions
    (fun i hi => by simp [physicalEndpoints,hi]) (right_connects hzc)
  exact ⟨b,X,z,W,fr,hz,conditions,jac,unique,w⟩

#print axioms right_valid
#print axioms right_connects
#print axioms orbit_of_budgets
end HopfSpec.MixedReport
