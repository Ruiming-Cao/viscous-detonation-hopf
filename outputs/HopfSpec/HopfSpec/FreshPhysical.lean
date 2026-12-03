import HopfSpec.FreshManifold

noncomputable section
open Set Metric
namespace HopfSpec

/-- The cold flux j keeps its initial sign. A possible first zero is
trapped because j² is nonincreasing on the whole half-line. -/
private theorem flux_nonneg {j c : ℝ → ℝ}
    (hd : ∀ t ∈ Ici (0:ℝ), HasDerivWithinAt j (-(c t)*j t) (Ici 0) t)
    (hc : ∀ t ∈ Ici (0:ℝ), 0 ≤ c t) (h₀ : 0 ≤ j 0) {t : ℝ} (ht : 0 ≤ t) :
    0 ≤ j t := by
  have hsq (x) (hx : x ∈ Ici (0:ℝ)) : HasDerivWithinAt (fun s => (j s)^2)
      (-2*c x*(j x)^2) (Ici 0) x := by
    convert (hd x hx).pow 2 using 1
    ring
  have hm := antitoneOn_of_hasDerivWithinAt_nonpos (convex_Ici (0:ℝ))
    (fun x hx => (hsq x hx).continuousWithinAt)
    (fun x hx => (hsq x (interior_subset hx)).mono interior_subset)
    (fun x hx => mul_nonpos_of_nonpos_of_nonneg
      (mul_nonpos_of_nonpos_of_nonneg (by norm_num) (hc x (interior_subset hx))) (sq_nonneg _))
  apply le_of_not_gt
  intro hn
  have cont : ContinuousOn j (Icc 0 t) :=
    (show ContinuousOn j (Ici 0) from fun x hx => (hd x hx).continuousWithinAt).mono Icc_subset_Ici_self
  obtain ⟨x,hx,hz⟩ := intermediate_value_Icc' ht cont (show (0:ℝ) ∈ Icc (j t) (j 0) from ⟨hn.le,h₀⟩)
  have hh := hm hx.1 ht hx.2
  change (j t)^2 ≤ (j x)^2 at hh
  rw [hz,zero_pow (by decide : 2 ≠ 0)] at hh
  exact (not_lt_of_ge hh) (sq_pos_of_ne_zero hn.ne)

private theorem lift_error {p : ProfilePoint} {r : ℝ} (h : dist p freshPoint ≤ r) (hr : r ≤ 1) :
    dist (liftProfilePoint p) fresh ≤ 2*r := by
  have h₀ := dist_nonneg.trans h
  have co := (dist_pi_le_iff h₀).mp h
  have v : |1-p 0| ≤ r := by simpa [freshPoint,Real.dist_eq,abs_sub_comm] using co 0
  have e : |p 1-freshEnergy| ≤ r := by simpa [freshPoint,Real.dist_eq] using co 1
  have sq : (1-p 0)^2 ≤ r := by
    calc (1-p 0)^2 = |1-p 0|^2 := (sq_abs _).symm
      _ ≤ r^2 := pow_le_pow_left₀ (abs_nonneg _) v 2
      _ ≤ r := by nlinarith only [mul_nonneg h₀ (sub_nonneg.mpr hr)]
  rw [dist_pi_le_iff (by positivity)]
  intro i
  fin_cases i
  · exact (co 0).trans (by linarith)
  · change |1-p 0-0| ≤ 2*r
    rw [sub_zero]; linarith only [v,h₀]
  · change |p 1+(1-p 0)^2/2-freshEnergy| ≤ 2*r
    rw [abs_le] at e ⊢
    constructor <;> linarith only [e.1,e.2,sq,sq_nonneg (1-p 0),h₀]
  · exact (co 2).trans (by linarith)

/-- Physical half of the chart. The estimate is in the four conserved PDE
variables (volume, velocity, gas total energy, fuel fraction). -/
theorem fresh_physical_tail (a : ℝ) {b : TailCoord} (hb : tailEnergy b ≤ (1/2000:ℝ)^2)
    (hj : 0 ≤ b 2) :
    ∃ w : ℝ → ProfilePoint, w 0=freshChart b ∧
      (∀ t > 0, rhs a (fun x => liftProfilePoint (w x)) t = 0) ∧ ∀ t ∈ Ici (0:ℝ),
      HasDerivWithinAt w (profileField a (w t)) (Ici 0) t ∧
      admissible (liftProfilePoint (w t)) ∧
      dist (liftProfilePoint (w t)) fresh ≤ 2*(Real.sqrt (tailEnergy b)*Real.exp (-10*t)) := by
  obtain ⟨w,h₀,hw⟩ := fresh_stable_tail a hb
  let r := fun t : ℝ => Real.sqrt (tailEnergy b)*Real.exp (-10*t)
  have hr t (ht : t ∈ Ici (0:ℝ)) : r t ≤ 1/2000 := by
    have hs := Real.sqrt_le_sqrt hb
    rw [Real.sqrt_sq (by norm_num : (0:ℝ) ≤ 1/2000)] at hs
    have he : Real.exp (-10*t) ≤ 1 := Real.exp_le_one_iff.mpr (by
      change 0 ≤ t at ht; linarith)
    exact (mul_le_of_le_one_right (Real.sqrt_nonneg _) he).trans hs
  have coords t (ht : t ∈ Ici (0:ℝ)) := (dist_pi_le_iff
    (dist_nonneg.trans (hw t ht).2.2.2)).mp (hw t ht).2.2.2
  have vol t (ht : t ∈ Ici (0:ℝ)) : 0 < w t 0 := by
    have h : |w t 0-1| ≤ 1/2000 := (coords t ht 0).trans (hr t ht)
    linarith only [(abs_le.mp h).1]
  have hd t (ht : t ∈ Ici (0:ℝ)) : HasDerivWithinAt (fun s => w s 3)
      (-((w t 0)^2/diffusivity)*w t 3) (Ici 0) t := by
    have d := hasDerivWithinAt_pi.mp (hw t ht).1 3
    rw [profileField_eq_components a (vol t ht).ne'] at d
    convert d using 1
    change -(_^2/diffusivity)*_ = rate a*ignition a (w t 1)*w t 2 - _^2*_/diffusivity
    rw [ignition,if_neg (not_lt.mpr (hw t ht).2.2.1)]
    ring
  refine ⟨w,h₀,?_,?_⟩
  · intro t ht
    apply profileField_stationary (l := 0) (r := t+1)
      (fun x hx => ((hw x hx.1).1).mono Icc_subset_Ici_self)
      (fun x hx => vol x hx.1.le)
    exact ⟨ht,by linarith⟩
  intro t ht
  have hflux := flux_nonneg hd (fun x _ => div_nonneg (sq_nonneg _) (by norm_num [diffusivity]))
    (show 0 ≤ w 0 3 by rw [h₀]; exact hj) ht
  have he : |w t 1-freshEnergy| ≤ 1/2000 := (coords t ht 1).trans (hr t ht)
  have hz : |w t 2-1| ≤ 1/2000 := (coords t ht 2).trans (hr t ht)
  refine ⟨(hw t ht).1,?_,lift_error (hw t ht).2.2.2 ((hr t ht).trans (by norm_num))⟩
  have ei : internal (liftProfilePoint (w t)) = w t 1 := by simp [internal,liftProfilePoint]
  refine ⟨vol t ht,?_,?_,?_⟩
  · rw [ei]; unfold freshEnergy at he; linarith only [(abs_le.mp he).1]
  · change 0 ≤ w t 2
    linarith only [(abs_le.mp hz).1]
  · change w t 2 ≤ 1
    linarith only [(hw t ht).2.1,hflux]

end HopfSpec
