import Round2acTrajectory

noncomputable section
open Set Filter Metric
open scoped Topology
namespace HopfSpec.MixedReport
open LeftArc.WeightedBatch PhysicalMatching

def paramEndpoints (a : ℝ) : SegmentEndpoints := fun _ => ParamQuarter.trajectory a (1/4)

/-- Every certified entrance has a true positive-volume base path.  The actual
parameter-aware quarter endpoint agrees on a neighborhood with the archived map. -/
theorem param_base_at_nodes {z : RowArray} (hz : z ∈ closedBall 0 1) (i : Fin 676) :
    (∃ u, ParamQuarter.Valid leftParam (nodes z i.castSucc) u) ∧
    paramEndpoints leftParam i =ᶠ[𝓝 (nodes z i.castSucc)] physicalEndpoints i := by
  have ht : (1/4:ℝ) ∈ Icc 0 (1/4) := by constructor <;> norm_num
  have eqt : paramEndpoints leftParam i = VolumeFlow.trajectory (1/4) :=
    funext (fun x => ParamQuarter.base_eq x ht)
  rw [eqt]
  by_cases hi : i.val<672
  · obtain ⟨u,start,du,dom,_⟩ := CoarseEuler.all_672_quarters (⟨i.val,hi⟩ : Fin 672)
      (node_in_entrance hz i.castSucc)
    have hot : PhysicalFlow.Valid (nodes z i.castSucc) u := ⟨start,du,dom⟩
    refine ⟨⟨u,start,du,fun s hs => (dom s hs).1⟩,?_⟩
    simpa only [physicalEndpoints,if_pos hi] using VolumeFlow.agrees_hot ⟨_,hot⟩ ht
  · exact ⟨⟨fun t => VolumeFlow.trajectory t (nodes z i.castSucc), right_valid hz i (not_lt.mp hi)⟩,by simp only [physicalEndpoints,if_neg hi]; rfl⟩

end HopfSpec.MixedReport
