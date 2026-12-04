import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Topology.ContinuousMap.Bounded.Normed

noncomputable section
open Filter Set Metric BoundedContinuousFunction Asymptotics
open scoped Topology NNReal BoundedContinuousFunction
namespace HopfSpec.ParamPerron
variable {ι E Y : Type*} [TopologicalSpace ι]
  [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup Y] [NormedSpace ℝ Y]

/-- Bounded operator of pointwise application along a path. -/
def multiplyPath (A : ι →ᵇ (E →L[ℝ] Y)) : (ι →ᵇ E) →L[ℝ] (ι →ᵇ Y) := by
  have bound (v : ι →ᵇ E) (t : ι) : ‖A t (v t)‖ ≤ ‖A‖*‖v‖ :=
    ((A t).le_opNorm (v t)).trans (mul_le_mul (A.norm_coe_le_norm t) (v.norm_coe_le_norm t)
      (norm_nonneg (v t)) (norm_nonneg A))
  let f (v : ι →ᵇ E) : ι →ᵇ Y := ofNormedAddCommGroup (fun t => A t (v t))
    (A.continuous.clm_apply v.continuous) (‖A‖*‖v‖) (bound v)
  let l : (ι →ᵇ E) →ₗ[ℝ] (ι →ᵇ Y) := {
    toFun := f
    map_add' := by intro x y; ext t; exact (A t).map_add _ _
    map_smul' := by intro r x; ext t; exact (A t).map_smul r _ }
  exact l.mkContinuous ‖A‖ (fun v => norm_ofNormedAddCommGroup_le _ (by positivity) (bound v))

theorem multiplyPath_apply (A : ι →ᵇ (E →L[ℝ] Y)) (v : ι →ᵇ E) (t : ι) :
    multiplyPath A v t=A t (v t) := rfl

/-- A strict derivative on a space of bounded paths; the time domain may be noncompact. -/
theorem superposition_strict (F : E → Y) (D : E → E →L[ℝ] Y) {K H : ℝ≥0}
    (lf : LipschitzWith K F) (ld : LipschitzWith H D) (df : ∀ y, HasFDerivAt F (D y) y)
    (u : ι →ᵇ E) :
    HasStrictFDerivAt (BoundedContinuousFunction.comp F lf)
      (multiplyPath (BoundedContinuousFunction.comp D ld u)) u := by
  have re (y z c : E) :
      ‖F y-F z-D c (y-z)‖ ≤ H*max ‖y-c‖ ‖z-c‖*‖y-z‖ := by
    let r := max ‖y-c‖ ‖z-c‖
    apply (convex_closedBall c r).norm_image_sub_le_of_norm_hasFDerivWithin_le'
      (fun w _ => (df w).hasFDerivWithinAt)
    · intro w hw
      rw [←dist_eq_norm]
      exact (ld.dist_le_mul w c).trans (mul_le_mul_of_nonneg_left hw H.coe_nonneg)
    · simpa only [mem_closedBall,dist_eq_norm] using le_max_right ‖y-c‖ ‖z-c‖
    · simpa only [mem_closedBall,dist_eq_norm] using le_max_left ‖y-c‖ ‖z-c‖
  rw [hasStrictFDerivAt_iff_isLittleO,isLittleO_iff]
  intro ε he
  have ct : Continuous (fun p : (ι →ᵇ E) × (ι →ᵇ E) => (H:ℝ)*max ‖p.1-u‖ ‖p.2-u‖) := by fun_prop
  have ev : ∀ᶠ p : (ι →ᵇ E) × (ι →ᵇ E) in 𝓝 (u,u), (H:ℝ)*max ‖p.1-u‖ ‖p.2-u‖ < ε :=
    ct.continuousAt (Iio_mem_nhds (by simpa using he))
  filter_upwards [ev] with p hp
  apply (BoundedContinuousFunction.norm_le (mul_nonneg he.le (norm_nonneg _))).mpr
  intro t
  apply (re (p.1 t) (p.2 t) (u t)).trans
  exact mul_le_mul ((mul_le_mul_of_nonneg_left (max_le_max ((p.1-u).norm_coe_le_norm t)
    ((p.2-u).norm_coe_le_norm t)) H.coe_nonneg).trans hp.le) ((p.1-p.2).norm_coe_le_norm t)
    (norm_nonneg _) he.le

#print axioms superposition_strict
end HopfSpec.ParamPerron

