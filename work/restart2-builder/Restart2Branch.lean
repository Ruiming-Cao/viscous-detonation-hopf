import Round2adPhysical
import Round2uAllRows

noncomputable section
open Set Filter Metric
open scoped Topology
namespace HopfSpec.MixedReport.FrozenRows
open LeftArc.WeightedBatch LeftFrame Parametric ParamModes FrozenGreen

/-- The completed row certificates close the final numerical hypothesis of the
local matching branch at the base parameter. -/
theorem certified_local_matching_branch :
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
  apply base_branch_with_actual_tail_and_quarters
  intro q _ _ _ _
  exact (RowBatch.all_frozen_rows q).trans (by norm_num)

#print axioms certified_local_matching_branch
end HopfSpec.MixedReport.FrozenRows
