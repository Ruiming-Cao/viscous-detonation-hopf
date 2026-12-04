import Round2adFrozenPaths
import Round2acPhysical

noncomputable section
open Filter Topology Set Metric
namespace HopfSpec.MixedReport.Parametric
open ParamModes LeftFrame FrozenGreen

abbrev modalChart (a : ℝ) := (physicalBlocks a).chart burntScale_pos.ne'

/-- A two-sided uniform estimate on the change from base coordinates to moving coordinates. -/
theorem chart_comparison :
    ∀ᶠ a in 𝓝 leftParam, ∀ x : ProfilePoint,
      ‖(modalChart a).symm (modalChart leftParam x)‖ ≤ 2*‖x‖ := by
  have lb : ∀ᶠ a in 𝓝 leftParam, ∀ y ∈ sphere (0:ProfilePoint) 1,
      (1/2 : ℝ) < ‖(modalChart leftParam).symm (modalChart a y)‖ := by
    apply (isCompact_sphere _ _).eventually_forall_of_forall_eventually
    intro y hy
    have c := (modalChart leftParam).symm.continuous.continuousAt.comp
      ((physical_charts_smooth (by norm_num [leftParam] : 0<leftParam) y).2.continuousAt)
    apply c.norm.tendsto (Ioi_mem_nhds ?_)
    change (1/2:ℝ) < ‖(modalChart leftParam).symm (modalChart leftParam y)‖
    simpa only [ContinuousLinearEquiv.symm_apply_apply,show ‖y‖=1 from mem_sphere_zero_iff_norm.mp hy] using
      (by norm_num : (1/2:ℝ)<1)
  filter_upwards [lb] with a ha
  intro x
  let w := (modalChart a).symm (modalChart leftParam x)
  change ‖w‖ ≤ _
  by_cases hw : w=0
  · rw [hw,norm_zero]; positivity
  have pos := norm_pos_iff.mpr hw
  have scale : |‖w‖⁻¹|=‖w‖⁻¹ := abs_of_pos (inv_pos.mpr pos)
  have sphereW : ‖w‖⁻¹ • w ∈ sphere (0:ProfilePoint) 1 := by
    rw [mem_sphere_zero_iff_norm,norm_smul,Real.norm_eq_abs,scale,inv_mul_cancel₀ pos.ne']
  have est := ha _ sphereW
  have idW : (modalChart leftParam).symm (modalChart a w)=x := by simp [w]
  rw [map_smul,map_smul,idW,norm_smul,Real.norm_eq_abs,scale,←div_eq_inv_mul] at est
  linarith only [(lt_div_iff₀ pos).mp est]

theorem moving_trapped {a : ℝ} {r : ℝ} {w : ℝ → ProfilePoint}
    (comp : ∀ x : ProfilePoint, ‖(modalChart a).symm (modalChart leftParam x)‖ ≤ 2*‖x‖)
    (size : 2*r≤burntRadius) (hw : BurntTrapped a (modalChart leftParam) r w) :
    BurntTrapped a (modalChart a) burntRadius w := by
  intro t ht
  refine ⟨(hw t ht).1,?_⟩
  have h := comp ((modalChart leftParam).symm (w t-burntPoint))
  rw [ContinuousLinearEquiv.apply_symm_apply] at h
  exact h.trans ((mul_le_mul_of_nonneg_left (hw t ht).2 (by norm_num : (0:ℝ)≤2)).trans size)

/-- Identify a moving-chart trapped orbit with any exact family at the same parameter. -/
theorem moving_tail_identification {a : ℝ} (ha : a∈Icc leftParam rightParam)
    {Y : ℝ → CutoffPoint → ProfilePoint} (hy : ExactTailCoordinates a (physicalBlocks a) Y)
    {w : ℝ → ProfilePoint} (hw : BurntTrapped a (modalChart a) burntRadius w)
    {p : CutoffPoint} (hp : 2*‖p‖≤burntRadius)
    (label : free (physicalBlocks a) (w 0-burntPoint)=p) :
    ∀ t≥0, burntCoords (modalChart a) w (-t)=Y t p := by
  obtain ⟨c,W,hm,_,_,uniq,_⟩ := burnt_uniform_cutoff ha
  have blk := blocks_matrix_injective (hm.trans hy.1.symm)
  subst c
  obtain ⟨v,hv,coord⟩ := (hy.2 p hp).1
  have head := coord 0
  rw [neg_zero] at head
  have normed := (hy.2 p hp).2
  have f := uniq ⟨p,hp⟩ w hw (congrFun label 0) (congrFun label 1)
  have g := uniq ⟨p,hp⟩ v hv ((congrFun head 0).trans normed.1) ((congrFun head 2).trans normed.2)
  intro t ht
  change (modalChart a).symm (w (-t)-burntPoint)=_
  rw [(f.trans g.symm) (neg_nonpos.mpr ht)]
  exact coord t

#print axioms chart_comparison
#print axioms moving_trapped
#print axioms moving_tail_identification
end HopfSpec.MixedReport.Parametric
