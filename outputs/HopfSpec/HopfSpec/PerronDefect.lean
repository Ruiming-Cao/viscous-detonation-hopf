import HopfSpec.BurntUniformTail
noncomputable section
open Set Metric BoundedContinuousFunction
open scoped BoundedContinuousFunction
namespace HopfSpec

/-- A bounded solution with zero incoming data has a uniform bound in terms of
its defect. The forcing may contain a term of size ‖x‖/8000. -/
theorem perron_defect_bound {l : ProfilePoint} {x f : ℝ → ProfilePoint} {B m : ℝ}
    (gap : ∀ i, 1/1000 ≤ |l i|) (cf : ContinuousOn f (Ici 0))
    (eqn : ∀ t ≥ 0, HasDerivWithinAt x (-(modalPart l (x t)+f t)) (Ici 0) t)
    (bd : ∀ t ≥ 0, ‖x t‖ ≤ B) (force : ∀ t ≥ 0, ‖f t‖ ≤ ‖x t‖/8000+m)
    (init : ∀ i, 0 < l i → x 0 i = 0) (hm : 0 ≤ m) :
    ∀ t ≥ 0, ‖x t‖ ≤ 2000*m := by
  let T := fun t : ℝ => max t 0
  have ht (t) : 0 ≤ T t := le_max_right _ _
  have ct : Continuous T := continuous_id.max continuous_const
  have cx := (show ContinuousOn x (Ici (0:ℝ)) from fun t h => (eqn t h).continuousWithinAt).comp_continuous ct ht
  let path : ℝ →ᵇ ProfilePoint := ofNormedAddCommGroup (fun t => x (T t)) cx B (fun t => bd _ (ht t))
  have pathbd t (h : 0 ≤ t) : ‖x t‖ ≤ ‖path‖ := by
    simpa [path,T,max_eq_left h] using path.norm_coe_le_norm t
  let g (i : Fin 4) (t : ℝ) := -(f (T t) i)
  have cg i : Continuous (g i) := ((continuous_apply i).comp (cf.comp_continuous ct ht)).neg
  have gb i t (_ : 0 ≤ t) : |g i t| ≤ ‖path‖/8000+m := by
    rw [show |g i t| = |f (T t) i| from abs_neg _]
    exact (norm_le_pi_norm (f (T t)) i).trans ((force _ (ht t)).trans (by linarith only [pathbd _ (ht t)]))
  have each i t (h : 0 ≤ t) : |x t i| ≤ ‖path‖/8+1000*m := by
    have pos : 0 < |l i| := lt_of_lt_of_le (by norm_num) (gap i)
    have hn := neg_ne_zero.mpr (abs_pos.mp pos)
    have d s (hs : 0 ≤ s) : HasDerivWithinAt (fun t => x t i)
        (-l i*x s i+g i s) (Ici 0) s := by
      simpa [modalPart,g,T,max_eq_left hs,neg_add,neg_mul,sub_eq_add_neg,add_comm] using
        (hasDerivWithinAt_pi.mp (eqn s hs) i)
    rw [perronScalar_unique (p := 0) hn (cg i) (gb i) d
      (fun t ht' => (norm_le_pi_norm (x t) i).trans (pathbd t ht')) (fun hc => init i (by linarith)) t h]
    refine (perronScalar_bound hn (cg i) (gb i) h).trans ?_
    rw [abs_zero,zero_add,abs_neg,div_le_iff₀ pos]
    nlinarith only [mul_le_mul_of_nonneg_left (gap i)
      (show 0 ≤ ‖path‖/8+1000*m by positivity)]
  have b : ‖path‖ ≤ ‖path‖/8+1000*m := by
    have n : 0 ≤ ‖path‖/8+1000*m := by positivity
    exact (BoundedContinuousFunction.norm_le n).mpr fun t =>
      (pi_norm_le_iff_of_nonneg n).mpr fun i => each i (T t) (ht t)
  intro t h
  linarith only [pathbd t h,b,hm]

/-- A negative spatial eigenvalue fixes its coordinate by boundedness. The
forcing bound transfers to that coordinate with gain at most one. -/
theorem perron_negative_component {l : ProfilePoint} {x f : ℝ → ProfilePoint} {B m : ℝ}
    {i : Fin 4} (hi : l i ≤ -1) (cf : ContinuousOn f (Ici 0))
    (eqn : ∀ t ≥ 0, HasDerivWithinAt x (-(modalPart l (x t)+f t)) (Ici 0) t)
    (bd : ∀ t ≥ 0, ‖x t‖ ≤ B) (force : ∀ t ≥ 0, ‖f t‖ ≤ m) :
    ∀ t ≥ 0, |x t i| ≤ m := by
  let g (s : ℝ) := -(f (max s 0) i)
  have ct : Continuous (fun s : ℝ => max s 0) := continuous_id.max continuous_const
  have cg : Continuous g := ((continuous_apply i).comp
    (cf.comp_continuous ct (fun s => le_max_right s 0))).neg
  have gb s (_ : 0 ≤ s) : |g s| ≤ m := (abs_neg _).le.trans
    ((norm_le_pi_norm (f (max s 0)) i).trans (force _ (le_max_right _ _)))
  have hn : -l i ≠ 0 := by linarith
  have hd s (hs : 0 ≤ s) : HasDerivWithinAt (fun t => x t i)
      (-l i*x s i+g s) (Ici 0) s := by
    simpa [modalPart,g,max_eq_left hs,neg_add,neg_mul,sub_eq_add_neg,add_comm] using
      (hasDerivWithinAt_pi.mp (eqn s hs) i)
  intro t ht
  rw [perronScalar_unique (p := 0) hn cg gb hd (fun s hs => (norm_le_pi_norm _ i).trans (bd s hs))
    (fun h => False.elim (by linarith only [hi,h])) t ht]
  refine (perronScalar_bound hn cg gb ht).trans ?_
  rw [abs_zero,zero_add,abs_of_pos (by linarith only [hi] : 0 < -l i),div_le_iff₀ (by linarith only [hi])]
  have hm := (norm_nonneg _).trans (force 0 le_rfl)
  nlinarith only [mul_le_mul_of_nonneg_left hi hm]

end HopfSpec
