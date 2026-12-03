import Round2acBase
import Round2acQuarter
import Round2acSlice

noncomputable section
open Set Filter Metric
open scoped Topology
namespace HopfSpec.MixedReport.FrozenRows
open LeftArc.WeightedBatch LeftFrame Parametric ParamModes

/-- On the entire certified node box the endpoint regularity is unconditional. -/
theorem mesh_quarter_regular {z : RowArray} (hz : z ∈ closedBall 0 1) (i : Fin 676) :
    (∀ᶠ q : ParamQuarter.Aug in 𝓝 (leftParam,nodes z i.castSucc),
        ParamQuarter.Valid q.1 q.2 (fun t => ParamQuarter.trajectory q.1 t q.2)) ∧
    ∀ t∈Icc 0 (1/4:ℝ), ∃ D : ParamQuarter.Aug →L[ℝ] ProfilePoint,
      HasStrictFDerivAt (fun q : ParamQuarter.Aug => ParamQuarter.trajectory q.1 t q.2) D
        (leftParam,nodes z i.castSucc) :=
  ParamQuarter.quarter_strict (by norm_num [leftParam]) (param_base_at_nodes hz i).1

/-- Use the actual parameterized quarter maps throughout the entire finite mesh. -/
theorem base_branch_with_actual_quarters
    (rows : ∀ q : Row, q≠0 → q≠1 → q≠677 → q≠2706 → (∑ j : Row, |coeff q j|)≤1/25) :
    ∃ X₀ z, Frame (physicalBlocks leftParam) X₀ ∧ z ∈ ball (0:RowArray) 1 ∧
      systemConditions (physicalBlocks leftParam) X₀ (recenteredEndpoints physicalEndpoints) z ∧
      (∃ Y : ℝ → ℝ → CutoffPoint → ProfilePoint, Y leftParam=X₀ ∧
        ∀ a ∈ Icc leftParam rightParam, ExactTailCoordinates a (physicalBlocks a) (Y a)) ∧
      ∀ (X : ℝ → ℝ → CutoffPoint → ProfilePoint),
        X leftParam=X₀ →
        (∃ B : (ℝ × CutoffPoint) →L[ℝ] ProfilePoint, HasStrictFDerivAt
          (fun p : ℝ × CutoffPoint => X p.1 0 p.2) B
          (leftParam,free (physicalBlocks leftParam) (nodes z 0))) →
        ∃ g : ℝ → RowArray, g leftParam=z ∧ ContinuousAt g leftParam ∧
          (∀ᶠ s in 𝓝 leftParam, systemConditions (physicalBlocks s) (X s) (recenteredEndpoints (paramEndpoints s)) (g s) ∧
            ∀ i : Fin 676, ParamQuarter.Valid s (nodes (g s) i.castSucc)
              (fun t => ParamQuarter.trajectory s t (nodes (g s) i.castSucc))) ∧
          (∀ᶠ p : Domain in 𝓝 (leftParam,z), systemConditions (physicalBlocks p.1) (X p.1)
            (recenteredEndpoints (paramEndpoints p.1)) p.2 → p.2=g p.1) := by
  obtain ⟨X₀,z,frame,inside,root,Y,branch⟩ := base_branch_in_physical_modes rows
  refine ⟨X₀,z,frame,inside,root,Y,?_⟩
  intro X hX graphDer
  have cert := fun i => param_base_at_nodes (ball_subset_closedBall inside) i
  have flow := fun i => mesh_quarter_regular (ball_subset_closedBall inside) i
  have derivs (i : Fin 676) := (flow i).2 (1/4) (by constructor <;> norm_num)
  obtain ⟨g,val,cont,pr,pu⟩ := branch X (pinEndpoints paramEndpoints) hX
    (pinEndpoints_base _) graphDer (fun i => by
      obtain ⟨D,hD⟩ := derivs i
      exact ⟨D,pinEndpoints_strict paramEndpoints i _ hD (cert i).2⟩)
  obtain ⟨realRoot,realUnique⟩ := unpin_branch physicalBlocks X paramEndpoints z g
    (fun i => (cert i).2) val cont pr pu
  refine ⟨g,val,cont,realRoot.and ?_,realUnique⟩
  apply eventually_all.mpr
  intro i
  have path : Tendsto (fun a : ℝ => (a,g a)) (𝓝 leftParam) (𝓝 (leftParam,z)) := by
    rw [←val]
    exact tendsto_id.prodMk_nhds cont
  exact (((node_pair_strict i.castSucc (leftParam,z)).continuousAt.tendsto.comp path).eventually (flow i).1)

end HopfSpec.MixedReport.FrozenRows
