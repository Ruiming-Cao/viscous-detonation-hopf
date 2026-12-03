import Round2acTrajectory

noncomputable section
open Set Filter Metric
open scoped Topology ContDiff NNReal
namespace HopfSpec.ParamQuarter

abbrev Aug := ℝ × ProfilePoint
def domain : Set Aug := {p | 0<p.1 ∧ VolumeFlow.positive p.2}
def augmented (p : Aug) : Aug := (0,field p.1 p.2)

theorem domain_open : IsOpen domain := by
  change IsOpen ({p : Aug | 0 < p.1} ∩ {p : Aug | 0 < burntPoint 0 + p.2 0})
  exact (isOpen_lt continuous_const continuous_fst).inter
    (isOpen_lt continuous_const (continuous_const.add ((continuous_apply 0).comp continuous_snd)))

theorem augmented_smooth (p : Aug) (hp : p∈domain) : ContDiffAt ℝ ∞ augmented p := by
  have sm := profileField_joint_smooth hp.1 (x := burntPoint+p.2) hp.2
  exact contDiffAt_const.prodMk (sm.comp p (contDiffAt_fst.prodMk (contDiffAt_const.add contDiffAt_snd)))

theorem augmented_path {a : ℝ} {x : ProfilePoint} {u : ℝ → ProfilePoint}
    (hu : Valid a x u) :
    solvesOn (fun _ => augmented) (fun t => (a,u t)) 0 (1/4) := by
  intro t ht
  exact (hasDerivWithinAt_const t _ a).prodMk (hu.2.1 t ht)

theorem project_path {p : Aug} {w : ℝ → Aug} (init : w 0=p)
    (sol : solvesOn (fun _ => augmented) w 0 (1/4))
    (mem : ∀ t∈Icc 0 (1/4:ℝ), w t ∈ domain) :
    Valid p.1 p.2 (fun t => (w t).2) := by
  have d t (ht : t∈Icc 0 (1/4:ℝ)) : HasDerivWithinAt (fun s => (w s).1) 0 _ t :=
    (ContinuousLinearMap.fst ℝ ℝ ProfilePoint).hasFDerivAt.comp_hasDerivWithinAt t (sol t ht)
  have fixed := constant_of_has_deriv_right_zero (fun t ht => (d t ht).continuousWithinAt)
    (fun t ht => (d t (Ico_subset_Icc_self ht)).mono_of_mem_nhdsWithin (Icc_mem_nhdsGE_of_mem ht))
  refine ⟨congrArg Prod.snd init,?_,fun t ht => (mem t ht).2⟩
  intro t ht
  have eq : (w t).1=p.1 := (fixed t ht).trans (congrArg Prod.fst init)
  rw [←eq]
  exact (ContinuousLinearMap.snd ℝ ℝ ProfilePoint).hasFDerivAt.comp_hasDerivWithinAt t (sol t ht)

theorem compact_derivative_lipschitz {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    {G : E → E} (sm : ContDiff ℝ ∞ G) (supp : HasCompactSupport G) :
    ∃ H : ℝ≥0, LipschitzWith H (fderiv ℝ G) := by
  have sd : ContDiff ℝ 1 (fderiv ℝ G) := sm.fderiv_right (by norm_cast)
  have sc := sd.continuous_fderiv le_rfl
  have compact := (supp.fderiv (𝕜 := ℝ)).fderiv (𝕜 := ℝ)
  obtain ⟨C,bound⟩ := compact.exists_bound_of_continuousOn sc.continuousOn
  refine ⟨Real.toNNReal C,lipschitzWith_of_nnnorm_fderiv_le (sd.differentiable le_rfl) ?_⟩
  intro x
  by_cases h : x ∈ tsupport (fderiv ℝ (fderiv ℝ G))
  · exact NNReal.coe_le_coe.mp ((bound x h).trans (Real.le_coe_toNNReal C))
  · have zero : fderiv ℝ (fderiv ℝ G) x = 0 := by
      by_contra hn
      exact h (subset_closure (show x ∈ Function.support (fderiv ℝ (fderiv ℝ G)) from hn))
    rw [zero]
    simp

end HopfSpec.ParamQuarter
