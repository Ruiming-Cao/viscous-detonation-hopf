import HopfSpec.BurntUniformTail

noncomputable section
open Set Metric
open scoped NNReal
namespace HopfSpec

/-- Integrating two directional derivatives along corresponding line segments.
The first term controls the failure of the four arguments to form a parallelogram. -/
theorem four_point_estimate {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [NormedAddCommGroup F] [NormedSpace ℝ F] {f : E → F} {B : Set E} (cv : Convex ℝ B)
    {K H : ℝ≥0} (df : ∀ x ∈ B, DifferentiableAt ℝ f x)
    (small : ∀ x ∈ B, ‖fderiv ℝ f x‖ ≤ K) (lip : LipschitzOnWith H (fderiv ℝ f) B)
    {u v w z : E} (hu : u ∈ B) (hv : v ∈ B) (hw : w ∈ B) (hz : z ∈ B)
    {d : ℝ} (huw : ‖u-w‖ ≤ d) (hvz : ‖v-z‖ ≤ d) :
    ‖(f u-f v)-(f w-f z)‖ ≤ K*‖(u-v)-(w-z)‖ + H*d*‖w-z‖ := by
  let seg (x y : E) (t : ℝ) := y+t • (x-y)
  have eqs (x y : E) (t : ℝ) : seg x y t = (1-t) • y + t • x := by
    simp only [seg,sub_smul,one_smul,smul_sub]
    abel
  have mem {x y : E} (hx : x ∈ B) (hy : y ∈ B) {t : ℝ} (ht : t ∈ Icc 0 1) :
      seg x y t ∈ B := by
    rw [eqs]
    exact cv hy hx (sub_nonneg.mpr ht.2) ht.1 (by ring)
  have close (t : ℝ) (ht : t ∈ Icc 0 1) : ‖seg u v t-seg w z t‖ ≤ d := by
    rw [eqs,eqs,show (1-t) • v+t • u-((1-t) • z+t • w) =
        (1-t) • (v-z)+t • (u-w) by simp only [smul_sub]; abel]
    refine (norm_add_le _ _).trans ?_
    simp only [norm_smul,Real.norm_eq_abs,abs_of_nonneg (sub_nonneg.mpr ht.2),abs_of_nonneg ht.1]
    linarith only [mul_le_mul_of_nonneg_left hvz (sub_nonneg.mpr ht.2),
      mul_le_mul_of_nonneg_left huw ht.1]
  have deriv (x y : E) (t : ℝ) : HasDerivAt (seg x y) (x-y) t := by
    simpa [seg] using (((hasDerivAt_id t).smul_const (x-y)).const_add y)
  let g (t : ℝ) := f (seg u v t)-f (seg w z t)
  let g' (t : ℝ) := fderiv ℝ f (seg u v t) (u-v)-fderiv ℝ f (seg w z t) (w-z)
  have dg (t : ℝ) (ht : t ∈ Icc 0 1) : HasDerivWithinAt g (g' t) (Icc 0 1) t :=
    (((df _ (mem hu hv ht)).hasFDerivAt.comp_hasDerivAt t (deriv u v t)).sub
      ((df _ (mem hw hz ht)).hasFDerivAt.comp_hasDerivAt t (deriv w z t))).hasDerivWithinAt
  have bd t (ht : t ∈ Icc 0 1) : ‖g' t‖ ≤ K*‖(u-v)-(w-z)‖+H*d*‖w-z‖ := by
    let A := fderiv ℝ f (seg u v t)
    let D := fderiv ℝ f (seg w z t)
    have cl : ‖A-D‖ ≤ H*d := by
      rw [←dist_eq_norm]
      exact (lip.dist_le_mul _ (mem hu hv ht) _ (mem hw hz ht)).trans
        (mul_le_mul_of_nonneg_left (by simpa [dist_eq_norm] using close t ht) H.coe_nonneg)
    rw [show g' t = A ((u-v)-(w-z))+(A-D) (w-z) by simp [g',A,D]]
    exact (norm_add_le _ _).trans (add_le_add
      ((A.le_opNorm _).trans (mul_le_mul_of_nonneg_right (small _ (mem hu hv ht)) (norm_nonneg _)))
      (((A-D).le_opNorm _).trans (mul_le_mul_of_nonneg_right cl (norm_nonneg _))))
  have m := (convex_Icc (0:ℝ) 1).norm_image_sub_le_of_norm_hasDerivWithin_le dg bd
    (left_mem_Icc.mpr zero_le_one) (right_mem_Icc.mpr zero_le_one)
  simpa [g,seg,show f u-f w-(f v-f z) = (f u-f v)-(f w-f z) by abel] using m

end HopfSpec
