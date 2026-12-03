import HopfSpec.PerronGraph

noncomputable section
open Set Filter Metric BoundedContinuousFunction
open scoped Topology BoundedContinuousFunction NNReal
namespace HopfSpec

/-- Comparison of arbitrary bounded local solutions, with no prior exponential
decay assumption. The projection on the two free modes determines the tail. -/
theorem modal_tail_comparison {l : ProfilePoint} {N : ProfilePoint → ProfilePoint} {R δ : ℝ}
    {K : ℝ≥0} (lip : LipschitzOnWith K N (closedBall 0 R))
    (gap : ∀ i, 0 < |l i| ∧ 2*(K:ℝ) ≤ |l i|)
    {x y : ℝ → ProfilePoint}
    (hx : ∀ t ≥ 0, HasDerivWithinAt x (-(modalPart l (x t)+N (x t))) (Ici 0) t ∧ ‖x t‖ ≤ R)
    (hy : ∀ t ≥ 0, HasDerivWithinAt y (-(modalPart l (y t)+N (y t))) (Ici 0) t ∧ ‖y t‖ ≤ R)
    (hδ : 0 ≤ δ) (initial : ∀ i, 0 < l i → |x 0 i-y 0 i| ≤ δ) :
    ∀ t ≥ 0, dist (x t) (y t) ≤ 2*δ := by
  let T := fun t : ℝ => max t 0
  have ht (t) : 0 ≤ T t := le_max_right _ _
  have ct : Continuous T := continuous_id.max continuous_const
  have cx := (show ContinuousOn x (Ici (0:ℝ)) from fun t h => (hx t h).1.continuousWithinAt).comp_continuous ct ht
  have cy := (show ContinuousOn y (Ici (0:ℝ)) from fun t h => (hy t h).1.continuousWithinAt).comp_continuous ct ht
  let d : ℝ →ᵇ ProfilePoint := ofNormedAddCommGroup (fun t => x (T t)-y (T t)) (cx.sub cy) (R+R)
    (fun t => (norm_sub_le _ _).trans (add_le_add (hx _ (ht t)).2 (hy _ (ht t)).2))
  have diseq t : dist (x (T t)) (y (T t)) ≤ ‖d‖ := (d.norm_coe_le_norm t : _)
  have memx t : x (T t) ∈ closedBall 0 R := mem_closedBall_zero_iff.mpr (hx _ (ht t)).2
  have memy t : y (T t) ∈ closedBall 0 R := mem_closedBall_zero_iff.mpr (hy _ (ht t)).2
  let f (i : Fin 4) (t : ℝ) := -((N (x (T t))) i - (N (y (T t))) i)
  have hf i : Continuous (f i) := ((continuous_apply i).comp
    (lip.continuousOn.comp_continuous cx memx)).sub
    ((continuous_apply i).comp (lip.continuousOn.comp_continuous cy memy)) |>.neg
  have hM i t : |f i t| ≤ (K:ℝ)*‖d‖ := by
    rw [show |f i t| = dist (N (x (T t)) i) (N (y (T t)) i) from abs_neg _]
    exact (dist_le_pi_dist _ _ i).trans ((lip.dist_le_mul _ (memx t) _ (memy t)).trans
      (mul_le_mul_of_nonneg_left (diseq t) K.coe_nonneg))
  let p (i : Fin 4) := if 0 < l i then x 0 i-y 0 i else 0
  have hb i (t : ℝ) (h : 0 ≤ t) : |x t i-y t i| ≤ ‖d‖ := by
    have hh := (dist_le_pi_dist _ _ i).trans (diseq t)
    simpa [T,max_eq_left h,Real.dist_eq] using hh
  have hp i : |p i| ≤ δ := by by_cases h : 0 < l i <;> simp [p,h,initial,hδ]
  have each i (t : ℝ) (h : 0 ≤ t) : |x t i-y t i| ≤ δ+‖d‖/2 := by
    have hn : -l i ≠ 0 := neg_ne_zero.mpr (abs_pos.mp (gap i).1)
    have hd s (hs : 0 ≤ s) : HasDerivWithinAt (fun u => x u i-y u i)
        (-l i*(x s i-y s i)+f i s) (Ici 0) s := by
      convert ((hasDerivWithinAt_pi.mp (hx s hs).1) i).sub ((hasDerivWithinAt_pi.mp (hy s hs).1) i) using 1
      simp [modalPart,f,T,max_eq_left hs]
      ring
    rw [perronScalar_unique (p := p i) hn (hf i) (fun s _ => hM i s) hd
      (hb i) (fun h => by simp [p,show 0 < l i by linarith]) t h]
    refine (perronScalar_bound hn (hf i) (fun s _ => hM i s) h).trans (add_le_add (hp i) ?_)
    rw [abs_neg,div_le_iff₀ (gap i).1]
    linarith only [mul_le_mul_of_nonneg_right (gap i).2 (norm_nonneg d)]
  have sup : ‖d‖ ≤ δ+‖d‖/2 := by
    have hz : 0 ≤ δ+‖d‖/2 := by positivity
    refine (BoundedContinuousFunction.norm_le hz).mpr fun t => (pi_norm_le_iff_of_nonneg hz).mpr fun i => ?_
    exact each i (T t) (ht t)
  intro t h
  exact (show dist (x t) (y t) ≤ ‖d‖ by simpa [T,max_eq_left h] using diseq t).trans (by linarith)

end HopfSpec
