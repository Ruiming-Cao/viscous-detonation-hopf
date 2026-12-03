import Round2zPhysical
import Round2aaGraph
import Round2aaJumps
import Round2aaAssembly

noncomputable section
open Set Filter Metric
open scoped Topology
namespace HopfSpec.MixedReport.FrozenRows
open LeftArc.WeightedBatch LeftFrame Parametric

/-- Reduce strict differentiability of the full matching residual to the free labels,
the physical trace, and the individual segment endpoints at the actual base nodes. -/
theorem base_branch_of_endpoint_derivatives
    (rows : ∀ q : Row, q≠0 → q≠1 → q≠677 → q≠2706 → (∑ j : Row, |coeff q j|)≤1/25) :
    ∃ b₀ X₀ z, Frame b₀ X₀ ∧ z ∈ ball (0:RowArray) 1 ∧
      systemConditions b₀ X₀ (recenteredEndpoints physicalEndpoints) z ∧
      ∀ (b : ℝ → SaddleBlocks) (X : ℝ → ℝ → CutoffPoint → ProfilePoint) (H : ℝ → SegmentEndpoints),
        b leftParam=b₀ → X leftParam=X₀ → H leftParam=physicalEndpoints →
        (∃ A : (ℝ × ProfilePoint) →L[ℝ] CutoffPoint, HasStrictFDerivAt (fun p : ℝ × ProfilePoint => free (b p.1) p.2)
          A (leftParam,nodes z 0)) →
        (∃ B : (ℝ × CutoffPoint) →L[ℝ] ProfilePoint, HasStrictFDerivAt (fun p : ℝ × CutoffPoint => trace (b p.1) (X p.1) p.2)
          B (leftParam,free (b leftParam) (nodes z 0))) →
        (∀ i : Fin 676, ∃ L : (ℝ × ProfilePoint) →L[ℝ] ProfilePoint, HasStrictFDerivAt (fun p : ℝ × ProfilePoint => H p.1 i p.2)
          L (leftParam,nodes z i.castSucc)) →
        ∃ g : ℝ → RowArray, g leftParam=z ∧ ContinuousAt g leftParam ∧
          (∀ᶠ s in 𝓝 leftParam, systemConditions (b s) (X s) (recenteredEndpoints (H s)) (g s)) ∧
          (∀ᶠ p : Domain in 𝓝 (leftParam,z), systemConditions (b p.1) (X p.1)
            (recenteredEndpoints (H p.1)) p.2 → p.2=g p.1) := by
  obtain ⟨b₀,X₀,z,fr,inside,root,branch⟩ := base_matching_continuation rows
  refine ⟨b₀,X₀,z,fr,inside,root,?_⟩
  intro b X H hb hX hH hf ht he
  obtain ⟨A,hA⟩ := hf
  obtain ⟨B,hB⟩ := ht
  have graph := graph_rows_joint_strict b X frozenLeft leftParam (nodes z 0) hA hB
  obtain ⟨D,hD⟩ := graph_recentered_strict b X H leftParam z graph he
  exact branch b X H hb hX hH _ (system_of_graph_strict b X
    (fun a => recenteredEndpoints (H a)) (leftParam,z) hD)

end HopfSpec.MixedReport.FrozenRows

