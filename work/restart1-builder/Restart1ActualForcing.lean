import Restart1LocalSuperposition
import Round2adNeighborhood

noncomputable section
open Set Filter Metric BoundedContinuousFunction
open scoped Topology ContDiff BoundedContinuousFunction
namespace HopfSpec.ParamPerron

theorem actual_forcing {b : SaddleBlocks} (hm : b.matrix = burntJacobian leftParam) :
    ∃ N : ℝ × (ℝ →ᵇ ProfilePoint) → (ℝ →ᵇ ProfilePoint),
      (∀ w, ∃ D : (ℝ × (ℝ →ᵇ ProfilePoint)) →L[ℝ] (ℝ →ᵇ ProfilePoint),
        HasStrictFDerivAt N D w) ∧
      ∀ᶠ a in 𝓝 leftParam, ∀ u : ℝ →ᵇ ProfilePoint, ‖u‖≤burntRadius/2 →
        ∀ t, N (a,u) t = -chartResidual a (b.chart burntScale_pos.ne') b.speeds (u t) := by
  let e := b.chart burntScale_pos.ne'
  let O := {q : ℝ × ProfilePoint | 0<q.1 ∧ 0<(burntPoint+e q.2) 0}
  have volcont : Continuous (fun q : ℝ × ProfilePoint => (burntPoint+e q.2) 0) :=
    (continuous_apply 0).comp (continuous_const.add (e.continuous.comp continuous_snd))
  have ho : IsOpen O := (isOpen_lt continuous_const continuous_fst).inter (isOpen_lt continuous_const volcont)
  have sub : {leftParam} ×ˢ closedBall (0:ProfilePoint) (burntRadius/2) ⊆ O := by
    rintro ⟨a,x⟩ ⟨ha,hx⟩
    have eq : a=leftParam := ha
    refine ⟨eq ▸ (by norm_num [leftParam]),?_⟩
    have bounds := burnt_chart_constants (burnt_block_bounds (a:=leftParam)
      (by constructor <;> norm_num [leftParam,rightParam]) hm)
    have op : ‖e x‖ ≤ 100*‖x‖ := (e.toContinuousLinearMap.le_opNorm x).trans
      (mul_le_mul_of_nonneg_right bounds.2.2.1 (norm_nonneg _))
    have small := mem_closedBall_zero_iff.mp hx
    have coord := norm_le_pi_norm (e x) (0 : Fin 4)
    rw [Real.norm_eq_abs] at coord
    have vol := (strongBranch_volume_bounds (z:=0) ⟨le_rfl,zero_le_one⟩).1
    change 0 < zndVolume 0 + e x 0
    norm_num [burntRadius] at small
    linarith only [small,op,(abs_le.mp coord).1,vol]
  obtain ⟨N,ds,ev⟩ := param_forcing (ι:=ℝ) (F:=fun q => -chartResidual q.1 e b.speeds q.2)
    ho (isCompact_closedBall _ _) sub
    (fun q hq => (frozen_residual_smooth e b.speeds hq.1 hq.2).neg)
  refine ⟨N,ds,?_⟩
  filter_upwards [ev] with a h u hu
  exact h u (fun t => mem_closedBall_zero_iff.mpr ((u.norm_coe_le_norm t).trans hu))

#print axioms actual_forcing
end HopfSpec.ParamPerron
