import Round2adPhysical
import Round2uAllRows

noncomputable section
open Set Filter Metric
open scoped Topology
namespace HopfSpec.MixedReport.FrozenRows
open LeftArc.WeightedBatch LeftFrame Parametric ParamModes

/-- The matrix certificate and genuine endpoint derivatives at the same matching orbit. -/
theorem certified_base_profile_branch :
    ∃ (W : ℝ → ProfilePoint) (z : RowArray) (X : ℝ → TailPath) (g : ℝ → RowArray),
      Frame baseBlocks (X leftParam) ∧ z ∈ ball (0:RowArray) 1 ∧
      systemConditions baseBlocks (X leftParam) (recenteredEndpoints physicalEndpoints) z ∧
      Function.Bijective (fderiv ℝ (systemResidual baseBlocks (X leftParam)
        (recenteredEndpoints physicalEndpoints)) z) ∧
      isProfile leftParam (fun t => liftProfilePoint (W t)) ∧ W 0 0 = marker ∧
      (∀ i : Fin 677, W (i.val/4-168)=burntPoint+physicalNodes (nodes z) i) ∧
      (∀ t, 0<W t 0 ∧ 1/20≤W t 1 ∧ 0≤W t 2 ∧ 0≤W t 3 ∧ W t 2+W t 3≤1) ∧
      Monotone (fun t => W t 2) ∧ Monotone (fun t => W t 2+W t 3) ∧
      (∀ a∈Icc leftParam rightParam, ExactTailCoordinates a (physicalBlocks a) (X a)) ∧
      g leftParam=z ∧ ContinuousAt g leftParam ∧
      (∀ᶠ s in 𝓝 leftParam, systemConditions (physicalBlocks s) (X s)
        (recenteredEndpoints (paramEndpoints s)) (g s) ∧
        ∀ i : Fin 676, ParamQuarter.Valid s (nodes (g s) i.castSucc)
          (fun t => ParamQuarter.trajectory s t (nodes (g s) i.castSucc))) ∧
      (∀ᶠ p : Domain in 𝓝 (leftParam,z), systemConditions (physicalBlocks p.1) (X p.1)
        (recenteredEndpoints (paramEndpoints p.1)) p.2 → p.2=g p.1) := by
  obtain ⟨b,X₀,z,W,fr,hz,root,regular,_,ode,left,right,phase,mesh,_⟩ :=
    orbit_after_677 VerifiedTail.next164 (fun q _ _ _ _ =>
      (RowBatch.all_frozen_rows q).trans (by norm_num))
  have pos : 0<leftParam := by norm_num [leftParam]
  have hb := physicalBlocks_eq pos fr.1.1
  subst b
  have closed := ball_subset_closedBall hz
  obtain ⟨X,B,slice,exactX,traceD,_⟩ := actual_tail_at_node fr closed
  obtain ⟨profile,bounds,mz,mnj⟩ := ProfilePhysical.connector pos ode left right
  have cert := fun i => param_base_at_nodes closed i
  have flow := fun i => mesh_quarter_regular closed i
  let H := pinEndpoints paramEndpoints
  have H₀ : H leftParam=physicalEndpoints := pinEndpoints_base _
  let u := (leftParam,free baseBlocks (nodes z 0))
  have fst := (ContinuousLinearMap.fst ℝ ℝ CutoffPoint).hasStrictFDerivAt (x := u)
  have trace' := (physical_chart_strict pos (X leftParam 0 u.2)).comp u (fst.prodMk traceD)
  have graph := graph_rows_joint_strict physicalBlocks X frozenLeft leftParam (nodes z 0)
    (physical_free_strict pos _) trace'
  have ends (i : Fin 676) : ∃ D : (ℝ × ProfilePoint) →L[ℝ] ProfilePoint,
      HasStrictFDerivAt (fun p : ℝ × ProfilePoint => H p.1 i p.2) D (leftParam,nodes z i.castSucc) := by
    obtain ⟨D,hD⟩ := (flow i).2 (1/4) (by constructor <;> norm_num)
    exact ⟨D,pinEndpoints_strict paramEndpoints i _ hD (cert i).2⟩
  obtain ⟨D,hD⟩ := graph_recentered_strict physicalBlocks X H leftParam z graph ends
  obtain ⟨g,init,cont,pr,pu⟩ := matching_branch physicalBlocks X H leftParam z
    (by simpa only [slice,H₀] using root)
    (system_of_graph_strict physicalBlocks X (fun a => recenteredEndpoints (H a)) (leftParam,z) hD)
    (by simpa only [slice,H₀] using regular)
  obtain ⟨realRoot,realUnique⟩ := unpin_branch physicalBlocks X paramEndpoints z g
    (fun i => (cert i).2) init cont pr pu
  refine ⟨W,z,X,g,by simpa only [slice] using fr,hz,by simpa only [slice] using root,
    by simpa only [slice] using regular,profile,phase,mesh,bounds,mz,mnj,exactX,init,cont,
    realRoot.and ?_,realUnique⟩
  apply eventually_all.mpr
  intro i
  have path : Tendsto (fun a : ℝ => (a,g a)) (𝓝 leftParam) (𝓝 (leftParam,z)) := by
    rw [←init]
    exact tendsto_id.prodMk_nhds cont
  exact (((node_pair_strict i.castSucc (leftParam,z)).continuousAt.tendsto.comp path).eventually (flow i).1)

#print axioms certified_base_profile_branch
end HopfSpec.MixedReport.FrozenRows
