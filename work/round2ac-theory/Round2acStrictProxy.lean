import Round2acFlow
import Round2acLinear

noncomputable section
open Set Metric
open scoped Topology NNReal ContDiff
namespace HopfSpec.ParamFlow
private abbrev E := ℝ × ProfilePoint

/-- Strict joint derivatives of the same five-dimensional proxy time map on every
closed-quarter time slice, including each endpoint, from its actual variational equation. -/
theorem proxy_time_strict {G : E→E} {U : ℝ→E→E} {K H : ℝ≥0}
    (sm : ContDiff ℝ ∞ G) (jac : LipschitzWith H (fderiv ℝ G))
    (init : ∀ y, U 0 y=y)
    (sol : ∀ y, solvesOn (fun _=>G) (fun t=>U t y) 0 (1/4))
    (pair : ∀ x y t, t∈Quarter → dist (U t x) (U t y) ≤ dist x y*Real.exp (K*t))
    (x : E) :
    ∃ V : ℝ → E →L[ℝ] E, V 0=ContinuousLinearMap.id ℝ E ∧
      (∀ t∈Quarter, HasStrictFDerivAt (U t) (V t) x) ∧
      ∀ h, solvesOn (fun t z=>fderiv ℝ G (U t x) z) (fun t=>V t h) 0 (1/4) := by
  have path : ContinuousOn (fun t=>U t x) Quarter := fun t ht => (sol x t ht).continuousWithinAt
  have ct : ContinuousOn (fun t=>fderiv ℝ G (U t x)) Quarter :=
    jac.continuous.comp_continuousOn path
  obtain ⟨B,hB⟩ := isCompact_Icc.exists_bound_of_continuousOn ct
  obtain ⟨V,v0,jet⟩ := ParamQuarter.fundamental (fun t=>fderiv ℝ G (U t x)) ct
  refine ⟨V,v0,?_,jet⟩
  apply strict_time_of_tangent (K:=max 1 B) (C:=Real.exp K) (H:=H) (le_max_left ..)
    (Real.exp_pos _).le (sm.differentiable (by simp)) jac
    (fun t ht => (hB t ht).trans (le_max_right ..)) init sol _ v0 jet
  intro t ht y z
  have e := Real.exp_le_exp.mpr (mul_le_of_le_one_right K.coe_nonneg
    (show t≤1 by linarith only [ht.2]))
  have q := (pair y z t ht).trans (mul_le_mul_of_nonneg_left e (dist_nonneg : 0 ≤ dist y z))
  simpa only [dist_eq_norm,mul_comm (‖y-z‖)] using q

#print axioms proxy_time_strict
end HopfSpec.ParamFlow
