import HopfSpec.StrongBranch
import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Analysis.Calculus.Deriv.Inverse
import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus

noncomputable section
open Set Filter MeasureTheory
open scoped Topology Interval
namespace HopfSpec

/-- In log-fuel coordinates the inverse reaction factor has no pole.
The continuation above fuel 1 is used only to construct a global inverse. -/
private def fuel (s : ℝ) := min (Real.exp s) 1
private theorem fuel_mem (s : ℝ) : fuel s ∈ Icc (0:ℝ) 1 :=
  ⟨le_min (Real.exp_pos s).le zero_le_one, min_le_right _ _⟩
private def density (a s : ℝ) := Real.exp (a/(zndTemperature (fuel s)-ignitionTemp))
private theorem density_cont (a : ℝ) : Continuous (density a) :=
  Real.continuous_exp.comp (continuous_const.div
    ((continuous_zndTemperature.comp (Real.continuous_exp.min continuous_const)).sub
      continuous_const) (fun s => (sub_pos.mpr (strongBranch_hot (fuel_mem s))).ne'))
private theorem density_ge {a : ℝ} (ha : 0 ≤ a) (s : ℝ) : 1 ≤ density a s :=
  Real.one_le_exp (div_nonneg ha (sub_nonneg.mpr (strongBranch_hot (fuel_mem s)).le))

private def clock (a s : ℝ) := ∫ v in (0:ℝ)..s, density a v
private theorem clock_zero (a : ℝ) : clock a 0 = 0 := by simp [clock]
private theorem clock_deriv (a s : ℝ) : HasDerivAt (clock a) (density a s) s :=
  intervalIntegral.integral_hasDerivAt_right ((density_cont a).intervalIntegrable _ _)
    (density_cont a).aestronglyMeasurable.stronglyMeasurableAtFilter (density_cont a).continuousAt

private theorem clock_orderIso {a : ℝ} (ha : 0 ≤ a) :
    ∃ e : ℝ ≃o ℝ, (e : ℝ → ℝ) = clock a := by
  have hd : Differentiable ℝ (clock a) := fun s => (clock_deriv a s).differentiableAt
  have hl (s : ℝ) : 1 ≤ deriv (clock a) s := (clock_deriv a s).deriv ▸ density_ge ha s
  have hmono := strictMono_of_deriv_pos (fun s => lt_of_lt_of_le zero_lt_one (hl s))
  have hinc := @mul_sub_le_image_sub_of_le_deriv (clock a) hd 1 hl
  have htop : Tendsto (clock a) atTop atTop := by
    apply tendsto_atTop_mono' atTop _ tendsto_id
    filter_upwards [eventually_ge_atTop (0:ℝ)] with s hs
    simpa [clock_zero] using hinc hs
  have hbot : Tendsto (clock a) atBot atBot := by
    apply tendsto_atBot_mono' atBot _ tendsto_id
    filter_upwards [eventually_le_atBot (0:ℝ)] with s hs
    simpa [clock_zero] using hinc hs
  exact ⟨hmono.orderIsoOfSurjective _ (hd.continuous.surjective htop hbot), rfl⟩

private theorem density_log (a : ℝ) {z : ℝ} (hz : 0 < z) (hu : z ≤ 1) :
    density a (Real.log z) = (ignition a (zndTemperature z))⁻¹ := by
  simp only [density, fuel, Real.exp_log hz, min_eq_left hu, ignition,
    if_pos (strongBranch_hot ⟨hz.le,hu⟩), neg_div, Real.exp_neg, inv_inv]

private theorem logClock_deriv (a : ℝ) {z : ℝ} (hz : 0 < z) (hu : z ≤ 1) :
    HasDerivAt (fun y => clock a (Real.log y))
      (1/(ignition a (zndTemperature z)*z)) z := by
  simpa [density_log a hz hu, one_div, mul_comm, div_eq_mul_inv] using
    (clock_deriv a (Real.log z)).comp z (Real.hasDerivAt_log hz.ne')

private theorem clock_half (a : ℝ) : clock a (Real.log (1/2)) = -10 * rate a := by
  let f := fun z => 1 / (ignition a (zndTemperature z) * z)
  have hb : (1/2:ℝ) ≤ 1 := by norm_num
  have hc : ContinuousOn f (Icc (1/2:ℝ) 1) := by
    apply ContinuousOn.congr (f := fun z => density a (Real.log z) / z)
    · exact (((density_cont a).continuousOn.comp (Real.continuousOn_log.mono
        (fun z hz => ne_of_gt (by linarith [hz.1] : 0 < z))) (fun _ _ => mem_univ _)).div
        continuous_id.continuousOn (fun z hz => ne_of_gt (by linarith [hz.1])))
    · intro z hz
      dsimp [f]
      rw [density_log a (show 0 < z by linarith [hz.1]) hz.2]
      simp [div_eq_mul_inv, mul_comm]
  have hi := intervalIntegral.integral_eq_sub_of_hasDerivAt
    (a := (1/2:ℝ)) (b := 1) (f' := f)
    (fun z hz => logClock_deriv a (show 0 < z by
      rw [uIcc_of_le hb] at hz; linarith [hz.1]) (by rw [uIcc_of_le hb] at hz; exact hz.2))
    (hc.intervalIntegrable_of_Icc hb)
  simp only [Real.log_one, clock_zero, zero_sub] at hi
  change clock a (Real.log (1/2)) = -10 * ((∫ z in (1/2:ℝ)..1, f z)/10)
  linarith

theorem rate_pos {a : ℝ} (ha : 0 ≤ a) : 0 < rate a := by
  obtain ⟨e,he⟩ := clock_orderIso ha
  have hs := e.strictMono (Real.log_neg (by norm_num : (0:ℝ) < 1/2) (by norm_num))
  change (e : ℝ → ℝ) _ < (e : ℝ → ℝ) _ at hs
  rw [he, clock_zero, clock_half] at hs
  linarith

theorem halfLength_rate {a : ℝ} (ha : 0 ≤ a) : halfLength a (rate a) := by
  obtain ⟨e,he⟩ := clock_orderIso ha
  have hk := rate_pos ha
  have h0 : e 0 = 0 := congrFun he 0 |>.trans (clock_zero a)
  have hlog : e (Real.log (1/2)) = rate a * (-10) := by
    rw [congrFun he, clock_half, mul_comm]
  let z := fun x => Real.exp (e.symm (rate a * x))
  refine ⟨hk,z,?_,?_,?_,?_⟩
  · dsimp only [z]
    rw [mul_zero, ← h0, e.symm_apply_apply, Real.exp_zero]
  · dsimp [z]
    rw [← hlog, e.symm_apply_apply, Real.exp_log (by norm_num)]
  · exact Real.tendsto_exp_atBot.comp (e.symm.tendsto_atBot.comp
      ((tendsto_const_mul_atBot_of_pos hk).2 tendsto_id))
  · intro x hx
    let s := e.symm (rate a*x)
    have hs : s ≤ 0 := (e.le_iff_le).1 (by
      change e (e.symm _) ≤ e 0
      rw [e.apply_symm_apply, h0]
      exact mul_nonpos_of_nonneg_of_nonpos hk.le hx)
    have hz : z x ≤ 1 := Real.exp_le_one_iff.mpr hs
    refine ⟨Real.exp_pos _,hz,?_⟩
    have hd : HasDerivAt e (density a s) s := he.symm ▸ clock_deriv a s
    have hInv := HasDerivAt.of_local_left_inverse
      (g := (e.symm : ℝ → ℝ)) (a := rate a*x) e.symm.continuous.continuousAt hd
      (Real.exp_pos _).ne' (Eventually.of_forall e.apply_symm_apply)
    have hlin : HasDerivAt (fun y => rate a*y) (rate a) x := by
      simpa using (hasDerivAt_id x).const_mul (rate a)
    have hz' := (Real.hasDerivAt_exp s).comp x (hInv.comp x hlin)
    apply HasDerivAt.hasDerivWithinAt
    convert hz' using 1
    have hi := density_log a (Real.exp_pos s) hz
    rw [Real.log_exp] at hi
    dsimp only [z]
    rw [hi, inv_inv]
    ring

theorem rate_unique {a k : ℝ} (h : halfLength a k) : k = rate a := by
  obtain ⟨_,z,h0,hh,_,hz⟩ := h
  let F := fun x => clock a (Real.log (z x))
  have hd (x : ℝ) (hx : x ≤ 0) : HasDerivWithinAt F k (Iic 0) x := by
    obtain ⟨hp,hu,hz'⟩ := hz x hx
    have hi : 0 < ignition a (zndTemperature (z x)) := by
      simp [ignition, if_pos (strongBranch_hot ⟨hp.le,hu⟩), Real.exp_pos]
    convert (logClock_deriv a hp hu).comp_hasDerivWithinAt x hz' using 1
    field_simp
    ring
  have hi := intervalIntegral.integral_eq_sub_of_hasDerivAt_of_le
    (f := F) (f' := fun _ => k) (a := (-10:ℝ)) (b := 0) (by norm_num)
    (fun x hx => (hd x hx.2).continuousWithinAt.mono Icc_subset_Iic_self)
    (fun x hx => (hd x hx.2.le).hasDerivAt (Iic_mem_nhds hx.2))
    intervalIntegrable_const
  simp only [F,h0,hh,Real.log_one,clock_zero,clock_half,intervalIntegral.integral_const,
    sub_neg_eq_add,zero_add,smul_eq_mul] at hi
  linarith

theorem halfLength_iff {a k : ℝ} (ha : 0 ≤ a) : halfLength a k ↔ k = rate a :=
  ⟨rate_unique, fun h => h ▸ halfLength_rate ha⟩

end HopfSpec
