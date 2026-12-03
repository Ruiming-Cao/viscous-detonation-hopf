import HopfSpec.BurntChartBounds
import HopfSpec.BurntRemainder

noncomputable section
open Set Metric
open scoped NNReal
namespace HopfSpec

/-- Radius in the modal coordinates at the specified fixed column scale. -/
def burntRadius : ℝ := 1/10^22

theorem burnt_residual_certificate {a : ℝ} (ha : a ∈ Icc leftParam rightParam)
    {b : SaddleBlocks} (hm : b.matrix = burntJacobian a) :
    LipschitzOnWith (1/8000) (chartResidual a (b.chart burntScale_pos.ne') b.speeds)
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
  change 50000000*((200+24*2250)*r*(100*dist x y))+burntScale*(100*dist x y) ≤ (1/8000:ℝ)*dist x y
  dsimp only [r,burntRadius,burntScale]
  linarith only [dist_nonneg (x := x) (y := y)]

/-- Uniform constants for each member of the family. No differentiability
of the selected chart in the family parameter is asserted here. -/
theorem burnt_uniform_graph {a : ℝ} (ha : a ∈ Icc leftParam rightParam) :
    ∃ b : SaddleBlocks, b.matrix = burntJacobian a ∧ 1/2000 ≤ b.decay ∧
      ‖(b.chart burntScale_pos.ne').toContinuousLinearMap‖ ≤ 100 ∧
      BurntGraphAt a b burntScale_pos burntRadius := by
  obtain ⟨b,hm⟩ := burnt_blocks_exist ha
  have bounds := burnt_chart_constants (burnt_block_bounds ha hm)
  refine ⟨b,hm,bounds.1,bounds.2.2.1,burnt_graph_of_chart (burnt_chart_of_residual_bound a b burntScale_pos ?_)⟩
  apply LipschitzOnWith.of_dist_le_mul
  intro x hx y hy
  refine ((burnt_residual_certificate ha hm).dist_le_mul x hx y hy).trans
    (mul_le_mul_of_nonneg_right ?_ dist_nonneg)
  rw [Real.coe_toNNReal _ (by linarith only [bounds.1])]
  change (1/8000:ℝ) ≤ b.decay/4
  linarith only [bounds.1]

theorem burnt_uniform_cutoff {a : ℝ} (ha : a ∈ Icc leftParam rightParam) :
    ∃ (b : SaddleBlocks) (W : {p : Fin 2 → ℝ // 2*‖p‖ ≤ burntRadius} → ℝ → ProfilePoint),
      b.matrix = burntJacobian a ∧
      (∀ p, burntCoords (b.chart burntScale_pos.ne') (W p) 0 0 = p.val 0 ∧
        burntCoords (b.chart burntScale_pos.ne') (W p) 0 2 = p.val 1 ∧
        BurntTrapped a (b.chart burntScale_pos.ne') burntRadius (W p)) ∧
      (∀ ξ ≤ 0, LipschitzWith 2 (fun p => burntCoords (b.chart burntScale_pos.ne') (W p) ξ)) ∧
      (∀ p (w : ℝ → ProfilePoint), BurntTrapped a (b.chart burntScale_pos.ne') burntRadius w →
        burntCoords (b.chart burntScale_pos.ne') w 0 0 = p.val 0 →
        burntCoords (b.chart burntScale_pos.ne') w 0 2 = p.val 1 → EqOn w (W p) (Iic 0)) ∧
      ∀ p L, 0 ≤ L → dist (W p (-L)) burntPoint ≤ 200*‖p.val‖*Real.exp (-L/2000) := by
  obtain ⟨b,hm,hη,hS,W,hp,hl,hu,hd⟩ := burnt_uniform_graph ha
  refine ⟨b,W,hm,hp,hl,hu,?_⟩
  intro p L hL
  apply (hd p L hL).trans
  apply mul_le_mul
  · exact mul_le_mul_of_nonneg_right (by linarith only [hS]) (norm_nonneg _)
  · apply Real.exp_le_exp.mpr
    linarith only [mul_le_mul_of_nonneg_right hη hL]
  · exact (Real.exp_pos _).le
  · positivity

end HopfSpec
