import Round2adPathContinuity
import Restart1Fixed

noncomputable section
open Filter Set Metric
open scoped Topology NNReal
namespace HopfSpec.FrozenGreen

private abbrev P := ℝ × CutoffPoint

private def inputLabels : CutoffPoint →L[ℝ] ProfilePoint := ContinuousLinearMap.pi ![
  ContinuousLinearMap.proj (0:Fin 2),0,ContinuousLinearMap.proj (1:Fin 2),0]

private theorem inputLabels_apply (q : CutoffPoint) : inputLabels q=labels q := by
  funext i; fin_cases i <;> rfl

theorem strict_of_forcing {b : SaddleBlocks} (hm : b.matrix=burntJacobian leftParam)
    {p : CutoffPoint} (hp : 2*‖p‖<burntRadius/2)
    (N : ℝ × Curves → Curves)
    (smooth : ∀ w, ∃ D : (ℝ × Curves) →L[ℝ] Curves, HasStrictFDerivAt N D w)
    (eqN : ∀ᶠ a in 𝓝 leftParam, ∀ u : Curves, (∀ t, u t∈innerBall) →
      ∀ t, N (a,u) t= -residual b a (u t)) :
    ∃ D : (ℝ × CutoffPoint) →L[ℝ] Curves, HasStrictFDerivAt (selected b) D (leftParam,p) := by
  let q₀ : P := (leftParam,p)
  let G := solver (-b.speeds) 1000 (base_gain hm)
  let T (w : P × Curves) := G (labels w.1.2,N (w.1.1,w.2))
  let S := closedBall (0:Curves) (burntRadius/2)
  have size : ∀ᶠ q : P in 𝓝 q₀, 2*‖q.2‖ < burntRadius/2 :=
    (show Continuous (fun q : P=>2*‖q.2‖) by fun_prop).continuousAt (Iio_mem_nhds hp)
  have rep := selected_near hm hp
  have inside : S∈𝓝 (selected b q₀) := closedBall_mem_nhds_of_mem (mem_ball_zero_iff.mpr
    ((represented_norm rep.self_of_nhds).trans_lt hp))
  have paths : ∀ᶠ q in 𝓝 q₀, selected b q ∈ S :=
    (rep.and size).mono (fun q h => mem_closedBall_zero_iff.mpr ((represented_norm h.1).trans h.2.le))
  have ballmem (u : Curves) (hu : u∈S) (t : ℝ) : u t∈innerBall :=
    mem_closedBall_zero_iff.mpr ((u.norm_coe_le_norm t).trans (mem_closedBall_zero_iff.mp hu))
  have hN := (continuous_fst.tendsto q₀).eventually eqN
  have hL := (continuous_fst.tendsto q₀).eventually (frozen_half_ball hm)
  have fixed : ∀ᶠ q in 𝓝 q₀, T (q,selected b q)=selected b q := by
    filter_upwards [rep,paths,hN] with q hr hin hn
    exact (represented_solver hr (base_gain hm) _ (fun t _=>hn _ (ballmem _ hin) t)).symm
  have lip : ∀ᶠ q in 𝓝 q₀, LipschitzOnWith (1/2) (fun v => T (q,v)) S := by
    filter_upwards [hN,hL] with q hn hl
    apply LipschitzOnWith.of_dist_le_mul
    intro v hv z hz
    have f : ‖N (q.1,v)-N (q.1,z)‖ ≤ (1/8000:ℝ)*‖v-z‖ := by
      apply (BoundedContinuousFunction.norm_le (by positivity)).mpr
      intro t
      change ‖N (q.1,v) t-N (q.1,z) t‖≤_
      rw [hn _ (ballmem _ hv),hn _ (ballmem _ hz),neg_sub_neg,norm_sub_rev]
      have e := hl.dist_le_mul _ (ballmem _ hv t) _ (ballmem _ hz t)
      rw [dist_eq_norm,dist_eq_norm] at e
      exact e.trans (mul_le_mul_of_nonneg_left ((v-z).norm_coe_le_norm t) (by norm_num))
    have eq : T (q,v)-T (q,z)=G (0,N (q.1,v)-N (q.1,z)) := by
      dsimp only [T]; rw [← map_sub]; simp
    rw [dist_eq_norm,eq,dist_eq_norm]
    have bd := solver_bound (-b.speeds) 1000 (base_gain hm) 0 (N (q.1,v)-N (q.1,z))
    change ‖solver _ _ _ _‖ ≤ ((1/2:ℝ≥0):ℝ)*‖v-z‖
    push_cast
    norm_num only [norm_zero,zero_add,NNReal.coe_ofNat] at bd
    linarith only [bd,f,norm_nonneg (v-z)]
  let w₀ := (q₀,selected b q₀)
  let A := (ContinuousLinearMap.fst ℝ ℝ CutoffPoint).comp (ContinuousLinearMap.fst ℝ P Curves)
  let B := (ContinuousLinearMap.snd ℝ ℝ CutoffPoint).comp (ContinuousLinearMap.fst ℝ P Curves)
  let J := A.prod (ContinuousLinearMap.snd ℝ P Curves)
  obtain ⟨D,dd⟩ := smooth (J w₀)
  have diff := G.hasStrictFDerivAt.comp w₀ (((inputLabels.comp B).hasStrictFDerivAt).prodMk
    (dd.comp w₀ J.hasStrictFDerivAt))
  have dT : HasStrictFDerivAt T (G.comp ((inputLabels.comp B).prod (D.comp J))) w₀ := by
    simpa only [Function.comp_def,ContinuousLinearMap.comp_apply, inputLabels_apply] using diff
  obtain ⟨L,h,_⟩ := ParamPerron.fixed_on_set dT inside paths lip fixed
  exact ⟨L,h⟩

#print axioms strict_of_forcing
end HopfSpec.FrozenGreen
