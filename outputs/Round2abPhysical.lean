import Round2aaPhysical
import Round2abFree
import Round2abTailFamily
import Round2abChart
import Round2abGap

noncomputable section
open Set Filter Metric
open scoped Topology
namespace HopfSpec.MixedReport.FrozenRows
open LeftArc.WeightedBatch LeftFrame Parametric ParamModes

/-- The signed physical saddle blocks fix both modal coordinate maps.  Only
the modal graph value at time zero and the true segment endpoints need derivatives. -/
theorem base_branch_in_physical_modes
    (rows : ∀ q : Row, q≠0 → q≠1 → q≠677 → q≠2706 → (∑ j : Row, |coeff q j|)≤1/25) :
    ∃ X₀ z, Frame (physicalBlocks leftParam) X₀ ∧ z ∈ ball (0:RowArray) 1 ∧
      systemConditions (physicalBlocks leftParam) X₀ (recenteredEndpoints physicalEndpoints) z ∧
      (∃ Y : ℝ → ℝ → CutoffPoint → ProfilePoint, Y leftParam=X₀ ∧
        ∀ a ∈ Icc leftParam rightParam, ExactTailCoordinates a (physicalBlocks a) (Y a)) ∧
      ∀ (X : ℝ → ℝ → CutoffPoint → ProfilePoint) (H : ℝ → SegmentEndpoints),
        X leftParam=X₀ → H leftParam=physicalEndpoints →
        (∃ B : (ℝ × CutoffPoint) →L[ℝ] ProfilePoint, HasStrictFDerivAt
          (fun p : ℝ × CutoffPoint => X p.1 0 p.2) B
          (leftParam,free (physicalBlocks leftParam) (nodes z 0))) →
        (∀ i : Fin 676, ∃ L : (ℝ × ProfilePoint) →L[ℝ] ProfilePoint,
          HasStrictFDerivAt (fun p : ℝ × ProfilePoint => H p.1 i p.2) L (leftParam,nodes z i.castSucc)) →
        ∃ g : ℝ → RowArray, g leftParam=z ∧ ContinuousAt g leftParam ∧
          (∀ᶠ s in 𝓝 leftParam, systemConditions (physicalBlocks s) (X s) (recenteredEndpoints (H s)) (g s)) ∧
          (∀ᶠ p : Domain in 𝓝 (leftParam,z), systemConditions (physicalBlocks p.1) (X p.1)
            (recenteredEndpoints (H p.1)) p.2 → p.2=g p.1) := by
  obtain ⟨b,X₀,z,fr,inside,root,applyBranch⟩ := base_branch_of_endpoint_derivatives rows
  have pos : 0<leftParam := by norm_num [leftParam]
  have hb := physicalBlocks_eq pos fr.1.1
  subst b
  refine ⟨X₀,z,fr,inside,root,exact_tail_family fr.1,?_⟩
  intro X H hX hH traceDer ends
  obtain ⟨B,dB⟩ := traceDer
  apply applyBranch physicalBlocks X H rfl hX hH ⟨_,physical_free_strict pos _⟩ _ ends
  let u := (leftParam,free (physicalBlocks leftParam) (nodes z 0))
  have fst := (ContinuousLinearMap.fst ℝ ℝ CutoffPoint).hasStrictFDerivAt (x := u)
  exact ⟨_,(physical_chart_strict pos (X leftParam 0 u.2)).comp u (fst.prodMk dB)⟩

end HopfSpec.MixedReport.FrozenRows
