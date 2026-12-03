import HopfSpec.NodePropagation

noncomputable section
open Set Metric
namespace HopfSpec

/-- Uniform comparison of two physical shooting nodes on a quarter arc. -/
theorem quarter_node_comparison {V : NodeEvolution} (flow : NodeFlow baseField V)
    {x y : ProfilePoint} (hx : ‖x‖≤2/10^13) (hy : ‖y‖≤2/10^13)
    {t : ℝ} (ht : t∈Icc 0 (1/4:ℝ)) : ‖V t x-V t y‖≤38*‖x-y‖ := by
  have unit : t∈unitSegment := ⟨ht.1,ht.2.trans (by norm_num)⟩
  have gain : Real.exp ((29/2)*t)≤38 :=
    (Real.exp_le_exp.mpr (by linarith only [ht.2] : (29/2)*t≤29/8)).trans
      (expCheck_sound (I:=NonemptyInterval.pure (29/8)) (J:=⟨(0,38),by decide⟩)
        (m:=8) (n:=12) (by decide +kernel) (x:=(29/8:ℝ)) ⟨by norm_num,by norm_num⟩).2
  simpa only [flow.initial] using (node_forward_comparison (flow.trajectory x hx)
    (flow.trajectory y hy) (fun _ hs => small_node_path flow hx hs)
    (fun _ hs => small_node_path flow hy hs) unit).trans
    (mul_le_mul_of_nonneg_right gain (norm_nonneg _))

/-- Valid at the boundary of the entry ball as well as in its interior. -/
theorem quarter_node_bounds {V : NodeEvolution} (flow : NodeFlow baseField V)
    {x : ProfilePoint} (hx : ‖x‖≤2/10^13) {t : ℝ} (ht : t∈Icc 0 (1/4:ℝ)) :
    ‖V t x‖≤38*‖x‖ ∧ HasFDerivAt (V t) (fderiv ℝ (V t) x) x ∧
      ‖fderiv ℝ (V t) x‖≤71 := by
  have unit : t∈unitSegment := ⟨ht.1,ht.2.trans (by norm_num)⟩
  have zero : V t 0=0 := by simpa using flow.growth 0 (by norm_num) t unit
  have gain : Real.exp (17*t)≤71 :=
    (Real.exp_le_exp.mpr (by linarith only [ht.2] : 17*t≤17/4)).trans
      (expCheck_sound (I:=NonemptyInterval.pure (17/4)) (J:=⟨(0,71),by decide⟩)
        (m:=8) (n:=12) (by decide +kernel) (x:=(17/4:ℝ)) ⟨by norm_num,by norm_num⟩).2
  obtain ⟨Y,y0,reg,eqn⟩ := flow.variation x hx
  have state := quarter_node_comparison flow hx (by norm_num : ‖(0:ProfilePoint)‖≤2/10^13) ht
  refine ⟨by simpa only [zero,sub_zero] using state,(reg t unit).1.differentiableAt.hasFDerivAt,?_⟩
  rw [(reg t unit).1.fderiv]
  apply ContinuousLinearMap.opNorm_le_bound _ (by norm_num)
  intro h
  have field := (baseField_derivatives_on (r:=1/10000) (by norm_num) le_rfl).1
  have deriv s (hs : s∈unitSegment) := eqn h s hs
  have bd s (hs : s∈unitSegment) : ‖fderiv ℝ baseField (V s x) (Y s h)‖≤17*‖Y s h‖+0 := by
    rw [add_zero]
    exact ((fderiv ℝ baseField _).le_opNorm _).trans (mul_le_mul_of_nonneg_right
      (field _ (small_node_path flow hx hs)).2 (norm_nonneg _))
  have gr := norm_le_gronwallBound_of_norm_deriv_right_le (fun s hs => (deriv s hs).continuousWithinAt)
    (fun s hs => (deriv s (Ico_subset_Icc_self hs)).mono_of_mem_nhdsWithin (Icc_mem_nhdsGE_of_mem hs))
    (le_refl _) (fun s hs => bd s (Ico_subset_Icc_self hs)) t unit
  rw [gronwallBound_ε0,sub_zero,y0,ContinuousLinearMap.id_apply] at gr
  rw [mul_comm ‖h‖] at gr
  exact gr.trans (mul_le_mul_of_nonneg_right gain (norm_nonneg _))

theorem quarter_node_interior_derivative {V : NodeEvolution} (flow : NodeFlow baseField V)
    {x : ProfilePoint} (hx : ‖x‖<2/10^13) {t : ℝ} (ht : t∈Icc 0 (1/4:ℝ)) :
    ‖fderiv ℝ (V t) x‖≤38 := by
  have lip : LipschitzOnWith 38 (V t) (closedBall 0 (2/10^13)) := by
    apply LipschitzOnWith.of_dist_le_mul
    intro u hu v hv
    simpa [dist_eq_norm] using quarter_node_comparison flow
      (mem_closedBall_zero_iff.mp hu) (mem_closedBall_zero_iff.mp hv) ht
  exact norm_fderiv_le_of_lipschitzOn ℝ
    (closedBall_mem_nhds_of_mem (mem_ball_zero_iff.mpr hx)) lip

#print axioms quarter_node_comparison
#print axioms quarter_node_bounds
#print axioms quarter_node_interior_derivative
end HopfSpec
