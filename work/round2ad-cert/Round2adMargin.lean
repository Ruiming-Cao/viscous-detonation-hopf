import HopfSpec.BurntUniformTail
import Round2zJoint

noncomputable section
open Set Metric
open scoped NNReal ContDiff
namespace HopfSpec

/-- Sharpen the archived chart estimate to leave room for a two-sided parameter perturbation.
The proof uses the same decomposition as burnt_residual_certificate. -/
theorem frozen_residual_margin {a : ℝ} (ha : a ∈ Icc leftParam rightParam)
    {b : SaddleBlocks} (hm : b.matrix = burntJacobian a) :
    LipschitzOnWith (11/100000) (chartResidual a (b.chart burntScale_pos.ne') b.speeds)
      (closedBall 0 burntRadius) := by
  let e := b.chart burntScale_pos.ne'
  let r := 100*burntRadius
  have bounds := burnt_chart_constants (burnt_block_bounds ha hm)
  have hS : ‖e.toContinuousLinearMap‖ ≤ 100 := bounds.2.2.1
  have hI : ‖e.symm.toContinuousLinearMap‖ ≤ 50000000 := bounds.2.2.2
  have hr : 0 ≤ r := by norm_num [r,burntRadius]
  have hr' : r ≤ 1/100 := by norm_num [r,burntRadius]
  have hrates := calibrated_rate_bounds ha
  have ar : |rate a| ≤ 2250 := by rw [abs_of_nonneg (by linarith only [hrates.1])]; exact hrates.2
  have er := burnt_remainder_lipschitz ha hr hr'
  have op (x : ProfilePoint) : ‖e x‖ ≤ 100*‖x‖ :=
    (e.toContinuousLinearMap.le_opNorm x).trans (mul_le_mul_of_nonneg_right hS (norm_nonneg _))
  have into x (h : x ∈ closedBall 0 burntRadius) : e x ∈ closedBall 0 r :=
    mem_closedBall_zero_iff.mpr ((op x).trans (mul_le_mul_of_nonneg_left (mem_closedBall_zero_iff.mp h) (by norm_num)))
  have eqv v : e.symm ((burntJacobian a).mulVec (e v))-modalPart b.speeds v = burntScale • b.mixing v := by
    rw [←hm,b.conjugacy burntScale_pos.ne']
    change e.symm (e (modalPart b.speeds v+burntScale • b.mixing v))-modalPart b.speeds v = _
    simp
  apply LipschitzOnWith.of_dist_le_mul
  intro x hx y hy
  have ed : dist (e x) (e y) ≤ 100*dist x y := by simpa [dist_eq_norm,map_sub] using op (x-y)
  let Δ := burntRemainder a (e x)-burntRemainder a (e y)
  have dp : ‖Δ‖ ≤ (200+24*2250)*r*(100*dist x y) := by
    have h := er.dist_le_mul _ (into x hx) _ (into y hy)
    rw [Real.coe_toNNReal _ (by positivity),dist_eq_norm] at h
    exact h.trans (mul_le_mul (mul_le_mul_of_nonneg_right (by linarith only [ar]) hr) ed dist_nonneg (by positivity))
  have first := (e.symm.toContinuousLinearMap.le_opNorm Δ).trans (mul_le_mul hI dp (norm_nonneg _) (by norm_num))
  have mix := b.mixing_le (x-y)
  have second : ‖burntScale • b.mixing (x-y)‖ ≤ burntScale*(100*dist x y) := by
    rw [norm_smul,Real.norm_eq_abs,abs_of_pos burntScale_pos,dist_eq_norm]
    exact mul_le_mul_of_nonneg_left (mix.trans (mul_le_mul_of_nonneg_right bounds.2.1 (norm_nonneg _))) burntScale_pos.le
  have md : modalPart b.speeds (x-y)=modalPart b.speeds x-modalPart b.speeds y :=
    funext fun i => mul_sub _ _ _
  have eqd : chartResidual a e b.speeds x-chartResidual a e b.speeds y =
      e.symm Δ + burntScale • b.mixing (x-y) := by
    rw [←eqv (x-y),md]
    simp only [chartResidual,Δ,burntRemainder,map_sub,Matrix.mulVec_sub]
    abel
  change dist (chartResidual a e b.speeds x) (chartResidual a e b.speeds y) ≤ _
  rw [dist_eq_norm,eqd]
  refine (norm_add_le _ _).trans ((add_le_add first second).trans ?_)
  change 50000000*((200+24*2250)*r*(100*dist x y))+burntScale*(100*dist x y) ≤ (11/100000:ℝ)*dist x y
  dsimp only [r,burntRadius,burntScale]
  linarith only [dist_nonneg (x := x) (y := y)]


theorem frozen_residual_smooth (e : ProfilePoint ≃L[ℝ] ProfilePoint) (l : ProfilePoint)
    {a : ℝ} {x : ProfilePoint} (ha : 0<a) (hv : 0<(burntPoint+e x) 0) :
    ContDiffAt ℝ ∞ (fun q : ℝ × ProfilePoint => chartResidual q.1 e l q.2) (a,x) := by
  have he : ContDiffAt ℝ ∞ (fun q : ℝ × ProfilePoint => burntPoint + e q.2) (a,x) :=
    contDiffAt_const.add (e.toContinuousLinearMap.contDiff.contDiffAt.comp _ contDiffAt_snd)
  have hf := (profileField_joint_smooth ha hv).comp (a,x) (contDiffAt_fst.prodMk he)
  apply ContDiffAt.sub (e.symm.toContinuousLinearMap.contDiff.contDiffAt.comp _ hf)
  apply contDiffAt_pi.mpr
  intro i
  exact contDiffAt_const.mul ((contDiff_apply ℝ ℝ i).contDiffAt.comp _ contDiffAt_snd)

#print axioms frozen_residual_margin
#print axioms frozen_residual_smooth
end HopfSpec
