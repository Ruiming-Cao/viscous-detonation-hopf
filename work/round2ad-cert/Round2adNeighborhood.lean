import Round2adMargin
import Round2abFamily
import Mathlib.Topology.Compactness.Compact

noncomputable section
open Set Filter Metric
open scoped NNReal Topology ContDiff
namespace HopfSpec

/-- The state derivative of the frozen-chart residual stays small uniformly
on compact interior balls as the parameter varies on either side of the base. -/
theorem frozen_residual_near {b : SaddleBlocks} (hm : b.matrix = burntJacobian leftParam)
    {r : ℝ} (hr : r < burntRadius)
    (hv : ∀ x ∈ closedBall (0 : ProfilePoint) r, 0 < (burntPoint + b.chart burntScale_pos.ne' x) 0) :
    ∀ᶠ a in 𝓝 leftParam, LipschitzOnWith (1/8000) (chartResidual a (b.chart burntScale_pos.ne') b.speeds)
      (closedBall 0 r) := by
  let e := b.chart burntScale_pos.ne'
  let R := fun a => chartResidual a e b.speeds
  let S := closedBall (0 : ProfilePoint) r
  let ok : Set (ℝ × ProfilePoint) := {q | DifferentiableAt ℝ (R q.1) q.2 ∧
      ‖fderiv ℝ (R q.1) q.2‖ < 1/8000}
  have pos : 0<leftParam := by norm_num [leftParam]
  have base := frozen_residual_margin (a:=leftParam) (by constructor <;> norm_num [leftParam,rightParam]) hm
  have small (x) (hx : x∈S) : ‖fderiv ℝ (R leftParam) x‖ ≤ 11/100000 := by
    have hi : x ∈ ball (0:ProfilePoint) burntRadius := lt_of_le_of_lt hx hr
    exact_mod_cast norm_fderiv_le_of_lipschitzOn ℝ (mem_of_superset (isOpen_ball.mem_nhds hi) ball_subset_closedBall) base
  have point (x) (hx : x∈S) : ok ∈ 𝓝 (leftParam,x) := by
    have sm : ContDiffAt ℝ ∞ (fun q : ℝ × ProfilePoint => R q.1 q.2) (leftParam,x) := frozen_residual_smooth e b.speeds pos (hv x hx)
    have proj : ContDiffAt ℝ ∞ (fun q : (ℝ × ProfilePoint) × ProfilePoint => (q.1.1,q.2)) ((leftParam,x),x) := (contDiffAt_fst.comp _ contDiffAt_fst).prodMk contDiffAt_snd
    have ext : ContDiffAt ℝ ∞ (fun q : (ℝ × ProfilePoint) × ProfilePoint => R q.1.1 q.2)
        ((leftParam,x),x) := by
      change ContDiffAt ℝ ∞ ((fun q : ℝ × ProfilePoint => R q.1 q.2) ∘ (fun q : (ℝ × ProfilePoint) × ProfilePoint => (q.1.1,q.2))) _
      exact ContDiffAt.comp _ sm proj
    change ContDiffAt ℝ ∞ (Function.uncurry (fun (q : ℝ × ProfilePoint) => R q.1)) ((leftParam,x),x) at ext
    have dc : ContDiffAt ℝ 0 (fun q : ℝ × ProfilePoint => fderiv ℝ (R q.1) q.2) (leftParam,x) :=
      ext.fderiv contDiffAt_snd (by norm_num)
    have hn := dc.continuousAt.norm (Iio_mem_nhds (lt_of_le_of_lt (small x hx) (by norm_num : (11/100000:ℝ)<1/8000)))
    have hc : ContinuousAt (fun q : ℝ × ProfilePoint => (burntPoint + e q.2) 0) (leftParam,x) := by fun_prop
    filter_upwards [hn, hc (Ioi_mem_nhds (hv x hx)), continuousAt_fst (Ioi_mem_nhds pos)] with q hN hV hP
    refine ⟨?_,hN⟩
    exact ((frozen_residual_smooth e b.speeds hP hV).comp q.2 (contDiffAt_const.prodMk contDiffAt_id)).differentiableAt (by simp)
  have uniform := (isCompact_closedBall (0:ProfilePoint) r).mem_prod_nhdsSet_of_forall
    (l:=𝓝 leftParam) (s:=ok) (fun x hx => by rw [←nhds_prod_eq]; exact point x hx)
  obtain ⟨A,hA,B,hB,sub⟩ := Filter.mem_prod_iff.mp uniform
  filter_upwards [hA] with a ha
  have bd (x) (hx : x∈S) := sub (Set.mk_mem_prod ha (subset_of_mem_nhdsSet hB hx))
  exact (convex_closedBall (0:ProfilePoint) r).lipschitzOnWith_of_nnnorm_fderiv_le
    (fun x hx => (bd x hx).1) (fun x hx => by exact_mod_cast (bd x hx).2.le)

theorem frozen_half_ball {b : SaddleBlocks} (hm : b.matrix = burntJacobian leftParam) :
    ∀ᶠ a in 𝓝 leftParam, LipschitzOnWith (1/8000) (chartResidual a (b.chart burntScale_pos.ne') b.speeds)
      (closedBall 0 (burntRadius/2)) := by
  apply frozen_residual_near hm (by norm_num [burntRadius])
  intro x hx
  have bounds := burnt_chart_constants (burnt_block_bounds (a:=leftParam)
    (by constructor <;> norm_num [leftParam,rightParam]) hm)
  let e := b.chart burntScale_pos.ne'
  have op : ‖e x‖ ≤ 100*‖x‖ := (e.toContinuousLinearMap.le_opNorm x).trans
    (mul_le_mul_of_nonneg_right bounds.2.2.1 (norm_nonneg _))
  have small := mem_closedBall_zero_iff.mp hx
  have coord := norm_le_pi_norm (e x) (0 : Fin 4)
  rw [Real.norm_eq_abs] at coord
  have vol := (strongBranch_volume_bounds (z:=0) ⟨le_rfl,zero_le_one⟩).1
  change 0 < zndVolume 0 + e x 0
  norm_num [burntRadius] at small
  linarith only [small,op,(abs_le.mp coord).1,vol]

#print axioms frozen_half_ball
#print axioms frozen_residual_near
end HopfSpec
