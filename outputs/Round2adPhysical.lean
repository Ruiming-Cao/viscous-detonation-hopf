import Round2acPhysical
import Round2adActualContinuity
import Restart1Family
import Restart1ActualPath

noncomputable section
open Set Filter Metric
open scoped Topology
namespace HopfSpec.MixedReport.FrozenRows
open LeftArc.WeightedBatch LeftFrame Parametric ParamModes FrozenGreen

theorem actual_tail_at_node {X₀ : TailPath} (fr : Frame baseBlocks X₀)
    {z : RowArray} (hz : z∈closedBall 0 1) :
    let p := free baseBlocks (nodes z 0)
    ∃ (X : ℝ → TailPath) (B : Labels →L[ℝ] ProfilePoint),
      X leftParam=X₀ ∧ (∀ a∈Icc leftParam rightParam, ExactTailCoordinates a (physicalBlocks a) (X a)) ∧
      HasStrictFDerivAt (fun q : Labels => X q.1 0 q.2) B (leftParam,p) ∧
      ∀ᶠ q : Labels in 𝓝 (leftParam,p), ∃ w, BurntTrapped q.1 (modalChart q.1) burntRadius w ∧
        ∀ t≥0, burntCoords (modalChart q.1) w (-t)=X q.1 t q.2 := by
  let p := free baseBlocks (nodes z 0)
  have size := base_label_margin fr hz
  have hp : 2*‖p‖ < burntRadius/2 := by
    change ‖p‖ < burntRadius/5 at size
    have pos : 0 < burntRadius := by norm_num [burntRadius]
    linarith
  obtain ⟨D,dD⟩ := frozen_selected_strict (physicalBlocks_matrix (by norm_num [leftParam] : 0<leftParam)) hp
  exact exact_family_of_selected_derivative fr hp dD

theorem base_branch_with_actual_tail_and_quarters
    (rows : ∀ q : Row, q≠0 → q≠1 → q≠677 → q≠2706 → (∑ j : Row, |coeff q j|)≤1/25) :
    ∃ (X : ℝ → TailPath) (z : RowArray) (B : Labels →L[ℝ] ProfilePoint) (g : ℝ → RowArray),
      Frame baseBlocks (X leftParam) ∧ z∈ball (0:RowArray) 1 ∧
      systemConditions baseBlocks (X leftParam) (recenteredEndpoints physicalEndpoints) z ∧
      (∀ a∈Icc leftParam rightParam, ExactTailCoordinates a (physicalBlocks a) (X a)) ∧
      HasStrictFDerivAt (fun q : Labels => X q.1 0 q.2) B (leftParam,free baseBlocks (nodes z 0)) ∧
      g leftParam=z ∧ ContinuousAt g leftParam ∧
          (∀ᶠ s in 𝓝 leftParam, systemConditions (physicalBlocks s) (X s) (recenteredEndpoints (paramEndpoints s)) (g s) ∧
            ∀ i : Fin 676, ParamQuarter.Valid s (nodes (g s) i.castSucc)
              (fun t => ParamQuarter.trajectory s t (nodes (g s) i.castSucc))) ∧
          (∀ᶠ p : Domain in 𝓝 (leftParam,z), systemConditions (physicalBlocks p.1) (X p.1)
            (recenteredEndpoints (paramEndpoints p.1)) p.2 → p.2=g p.1) := by
  obtain ⟨X₀,z,fr,hz,root,_,branch⟩ := base_branch_with_actual_quarters rows
  obtain ⟨X,B,eq,ex,hd,_⟩ := actual_tail_at_node fr (ball_subset_closedBall hz)
  obtain ⟨g,init,cont,valid,unique⟩ := branch X eq ⟨B,hd⟩
  exact ⟨X,z,B,g,by simpa only [eq] using fr,hz,by simpa only [eq] using root,ex,hd,init,cont,valid,unique⟩

#print axioms actual_tail_at_node
#print axioms base_branch_with_actual_tail_and_quarters
end HopfSpec.MixedReport.FrozenRows
