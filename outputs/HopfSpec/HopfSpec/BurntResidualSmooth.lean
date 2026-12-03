import HopfSpec.BurntUniformTail

noncomputable section
open Set Metric Filter
open scoped Topology NNReal
namespace HopfSpec
set_option maxHeartbeats 1400000

theorem field_hot_smooth (a : ℝ) {w : ProfilePoint} (hv : 0 < w 0)
    (ht : ignitionTemp < w 1) : ContDiffAt ℝ 3 (profileField a) w := by
  have h₁ := (continuous_apply (0 : Fin 4) (π := fun _ => ℝ)).continuousAt
    (Ioi_mem_nhds hv)
  have h₂ := (continuous_apply (1 : Fin 4) (π := fun _ => ℝ)).continuousAt
    (Ioi_mem_nhds ht)
  have eqn : profileField a =ᶠ[𝓝 w] hotField a := by
    filter_upwards [h₁,h₂] with z hz hy
    rw [profileField_eq_components a (show 0 < z 0 from hz).ne']
    simp only [hotField,ignition,if_pos (show ignitionTemp < z 1 from hy)]
  apply ContDiffAt.congr_of_eventuallyEq _ eqn
  have x (i : Fin 4) : ContDiffAt ℝ 3 (fun z : ProfilePoint => z i) w :=
    (contDiff_apply ℝ ℝ i).contDiffAt
  have c (r : ℝ) : ContDiffAt ℝ 3 (fun _ : ProfilePoint => r) w := contDiffAt_const
  have v := (x 0).sub (c 1)
  have m := (((x 0).mul v).add ((c gammaG).mul ((x 1).sub ((c freshEnergy).mul (x 0))))).neg
  have e := ((((v.pow 2).div_const 2).sub ((x 1).sub (c freshEnergy))).sub
    ((c (gammaG*freshEnergy)).mul v)).sub ((c heat).mul (((x 2).add (x 3)).sub (c 1)))
  have j := (((x 0).pow 2).mul (x 3)).div_const diffusivity
  apply contDiffAt_pi.mpr
  intro i
  fin_cases i
  · exact m.div_const diffusivity
  · exact ((x 0).mul e).div_const diffusivity
  · exact j
  · exact (((c (rate a)).mul (((c (-a)).div ((x 1).sub (c ignitionTemp))
      (sub_pos.mpr ht).ne').exp)).mul (x 2)).sub j

/-- The modal residual has a Lipschitz derivative on a certified closed ball.
The bound on its first derivative is numeric; the Hessian bound is existential. -/
theorem burnt_residual_derivatives {a : ℝ} (ha : a ∈ Icc leftParam rightParam)
    {b : SaddleBlocks} (hm : b.matrix = burntJacobian a) :
    let N := chartResidual a (b.chart burntScale_pos.ne') b.speeds
    let B := closedBall (0 : ProfilePoint) (burntRadius/2)
    (∀ x ∈ B, ContDiffAt ℝ 3 N x ∧ ‖fderiv ℝ N x‖ ≤ 1/8000) ∧
    ∃ H : ℝ≥0, LipschitzOnWith H (fderiv ℝ N) B := by
  dsimp only
  let e := b.chart burntScale_pos.ne'
  let N := chartResidual a e b.speeds
  let B := closedBall (0 : ProfilePoint) (burntRadius/2)
  have hs := (burnt_chart_constants (burnt_block_bounds ha hm)).2.2.1
  have sm x (hx : x ∈ B) : ContDiffAt ℝ 3 N x := by
    have sz : ‖e x‖ ≤ 1/100 := (e.toContinuousLinearMap.le_opNorm x).trans
      ((mul_le_mul hs (mem_closedBall_zero_iff.mp hx) (norm_nonneg _) (by norm_num)).trans
      (by norm_num [burntRadius]))
    have lo i := (abs_le.mp ((norm_le_pi_norm (e x) i).trans sz)).1
    have hp : 0 < (burntPoint+e x) 0 := by
      change 0 < zndVolume 0 + e x 0
      linarith only [burntVolume_certified.1,lo 0]
    have ht : ignitionTemp < (burntPoint+e x) 1 := by
      change ignitionTemp < zndTemperature 0 + e x 1
      unfold ignitionTemp
      linarith only [burntTemperature_certified.1,lo 1]
    have d : ContDiffAt ℝ 3 (modalPart b.speeds) x :=
      contDiffAt_pi.mpr fun i => (contDiffAt_const (c := b.speeds i)).mul ((contDiff_apply ℝ ℝ i).contDiffAt)
    exact (e.symm.toContinuousLinearMap.contDiff.contDiffAt.comp x
      ((field_hot_smooth a hp ht).comp x
      (contDiffAt_const.add e.toContinuousLinearMap.contDiff.contDiffAt))).sub d
  constructor
  · intro x hx
    refine ⟨sm x hx,?_⟩
    have h : closedBall (0 : ProfilePoint) burntRadius ∈ 𝓝 x :=
      closedBall_mem_nhds_of_mem (mem_ball_zero_iff.mpr
        ((mem_closedBall_zero_iff.mp hx).trans_lt (by norm_num [burntRadius])))
    exact norm_fderiv_le_of_lipschitzOn ℝ h (burnt_residual_certificate ha hm)
  · have d x (hx : x ∈ B) : ContDiffAt ℝ 2 (fderiv ℝ N) x :=
      (sm x hx).fderiv_right (by norm_num)
    have d₂ x (hx : x ∈ B) : ContDiffAt ℝ 1 (fderiv ℝ (fderiv ℝ N)) x :=
      (d x hx).fderiv_right (by norm_num)
    obtain ⟨M,hM⟩ := (isCompact_closedBall (0 : ProfilePoint) (burntRadius/2)).exists_bound_of_continuousOn
      (f := fderiv ℝ (fderiv ℝ N)) (fun x hx => (d₂ x hx).continuousAt.continuousWithinAt)
    refine ⟨M.toNNReal,(convex_closedBall (0 : ProfilePoint) _).lipschitzOnWith_of_nnnorm_fderiv_le
      (fun x hx => (d x hx).differentiableAt (by norm_num)) (fun x hx => ?_)⟩
    exact NNReal.coe_le_coe.mp ((hM x hx).trans (Real.le_coe_toNNReal M))

end HopfSpec
