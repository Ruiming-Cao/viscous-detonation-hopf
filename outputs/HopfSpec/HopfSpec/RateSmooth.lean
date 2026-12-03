import HopfSpec.StrongBranch
import Mathlib.Analysis.Calculus.ParametricIntervalIntegral
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Analysis.Calculus.ContDiff.Operations

noncomputable section
open Set Filter MeasureTheory
open scoped Topology Interval ContDiff
namespace HopfSpec

private def clamp (z : ℝ) := min (max z (1/2)) 1
private theorem clamp_bounds (z : ℝ) : 0 < clamp z ∧ clamp z ≤ 1 :=
  ⟨lt_min ((show (0:ℝ) < 1/2 by norm_num).trans_le (le_max_right _ _)) zero_lt_one,
    min_le_right _ _⟩
private theorem clamp_cont : Continuous clamp := (continuous_id.max continuous_const).min continuous_const
private def weight (z : ℝ) := (zndTemperature (clamp z) - ignitionTemp)⁻¹
private theorem weight_cont : Continuous weight :=
  ((continuous_zndTemperature.comp clamp_cont).sub continuous_const).inv₀
    (fun z => (sub_pos.mpr (strongBranch_hot ⟨(clamp_bounds z).1.le,(clamp_bounds z).2⟩)).ne')
private def kernel (n : ℕ) (a z : ℝ) :=
  weight z ^ n / clamp z * Real.exp (a * weight z)
private theorem kernel_cont (n : ℕ) : Continuous (fun p : ℝ × ℝ => kernel n p.1 p.2) := by
  exact (((weight_cont.comp continuous_snd).pow n).div (clamp_cont.comp continuous_snd)
    (fun p => (clamp_bounds p.2).1.ne')).mul
    (Real.continuous_exp.comp (continuous_fst.mul (weight_cont.comp continuous_snd)))
private def moment (n : ℕ) (a : ℝ) := ∫ z in (1/2:ℝ)..1, kernel n a z
private theorem kernel_deriv (n : ℕ) (a z : ℝ) :
    HasDerivAt (fun x => kernel n x z) (kernel (n+1) a z) a := by
  have h : HasDerivAt (fun x : ℝ => x*weight z) (weight z) a := by
    simpa using (hasDerivAt_id a).mul_const (weight z)
  convert (h.exp.const_mul (weight z ^ n / clamp z)) using 1
  unfold kernel
  rw [pow_succ]
  ring

private theorem deriv_integral_on_half (F G : ℝ → ℝ → ℝ)
    (hF : Continuous (fun p : ℝ × ℝ => F p.1 p.2))
    (hG : Continuous (fun p : ℝ × ℝ => G p.1 p.2))
    (hD : ∀ b z, HasDerivAt (fun y => F y z) (G b z) b) (a : ℝ) :
    HasDerivAt (fun b => ∫ z in (1/2:ℝ)..1, F b z) (∫ z in (1/2:ℝ)..1, G a z) a := by
  let K := Icc (a-1) (a+1) ×ˢ Icc (1/2:ℝ) 1
  have hK : IsCompact K := isCompact_Icc.prod isCompact_Icc
  have hB : BddAbove ((fun p : ℝ × ℝ => ‖G p.1 p.2‖) '' K) :=
    hK.bddAbove_image hG.norm.continuousOn
  obtain ⟨M,hM⟩ := hB
  have hslice (b : ℝ) : Continuous (F b) := hF.comp (continuous_const.prodMk continuous_id)
  have hslice' : Continuous (G a) := hG.comp (continuous_const.prodMk continuous_id)
  have hbnd : ∀ᵐ z : ℝ ∂volume, z ∈ Ι (1/2:ℝ) 1 → ∀ b ∈ Metric.ball a 1,
      ‖G b z‖ ≤ M := by
    filter_upwards with z hz b hb
    rw [uIoc_of_le (by norm_num : (1/2:ℝ) ≤ 1)] at hz
    have hd : |b-a| < 1 := by simpa [Metric.mem_ball, Real.dist_eq] using hb
    have hmem : (b,z) ∈ K := ⟨⟨by linarith [(abs_lt.mp hd).1],
      by linarith [(abs_lt.mp hd).2]⟩, hz.1.le,hz.2⟩
    exact hM (mem_image_of_mem _ hmem)
  exact (intervalIntegral.hasDerivAt_integral_of_dominated_loc_of_deriv_le
    (F := F) (F' := G) (μ := volume) (bound := fun _ => M)
    (a := (1/2:ℝ)) (b := 1) (x₀ := a) (ε := 1) zero_lt_one
    (Eventually.of_forall (fun b => (hslice b).aestronglyMeasurable))
    ((hslice a).intervalIntegrable _ _) hslice'.aestronglyMeasurable
    hbnd intervalIntegrable_const
    (Eventually.of_forall (fun z _ b _ => hD b z))).2

private theorem moment_deriv (n : ℕ) (a : ℝ) : HasDerivAt (moment n) (moment (n+1) a) a :=
  deriv_integral_on_half (kernel n) (kernel (n+1)) (kernel_cont n)
    (kernel_cont (n+1)) (kernel_deriv n) a

private theorem moment_smooth (j : ℕ) : ContDiff ℝ ∞ (moment j) := by
  apply contDiff_infty.mpr
  intro n
  induction n generalizing j with
  | zero => exact contDiff_zero.mpr (continuous_iff_continuousAt.mpr (fun a => (moment_deriv j a).continuousAt))
  | succ n ih =>
    rw [Nat.cast_succ]
    apply contDiff_succ_iff_deriv.mpr
    refine ⟨fun a => (moment_deriv j a).differentiableAt, by simp, ?_⟩
    have he : deriv (moment j) = moment (j+1) := funext (fun a => (moment_deriv j a).deriv)
    rw [he]
    exact ih (j+1)

private theorem rate_as_moment (a : ℝ) : rate a = moment 0 a / 10 := by
  unfold rate moment
  congr 1
  apply intervalIntegral.integral_congr
  intro z hz
  rw [uIcc_of_le (by norm_num : (1/2:ℝ) ≤ 1)] at hz
  have hp : 0 < z := by linarith [hz.1]
  have hc : clamp z = z := by rw [clamp, max_eq_left hz.1, min_eq_left hz.2]
  simp only [kernel, weight, pow_zero, hc, ignition, if_pos (strongBranch_hot ⟨hp.le,hz.2⟩),
    neg_div, Real.exp_neg, div_eq_mul_inv, neg_mul, mul_inv_rev, inv_inv, one_mul]

/-- Smoothness is with respect to the activation parameter along the calibrated family. -/
theorem rate_smooth : ContDiff ℝ ∞ rate := by
  rw [show rate = fun a => moment 0 a / 10 from funext rate_as_moment]
  simpa only [div_eq_mul_inv] using (moment_smooth 0).mul (contDiff_const (c := (10:ℝ)⁻¹))

end HopfSpec
