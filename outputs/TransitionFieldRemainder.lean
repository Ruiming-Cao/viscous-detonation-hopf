import LeftArcCalibrated

noncomputable section
open Set
open private expansion terms in HopfSpec.burnt_remainder_lipschitz

namespace HopfSpec.TransitionQuarter

private theorem rate_abs : |rate leftParam| ≤ 10 := by
  have h := LeftArc.calibrated_rate_mem
  norm_num [encloses,BurntTightInputs.rateBox] at h
  exact abs_le.mpr ⟨by linarith only [h.1],by linarith only [h.2]⟩

/-- On the small hot neighborhood the exponential factor reduces the slope. -/
private theorem ignition_diff {s : ℝ} (hs : |s| ≤ 1/100) :
    |ignition leftParam (zndTemperature 0+s)-ignition leftParam (zndTemperature 0)| ≤ |s|/2 := by
  let d := zndTemperature 0-ignitionTemp
  have hd : 4/5 ≤ d ∧ d ≤ 99/100 := by
    dsimp [d,ignitionTemp]; constructor <;> linarith only [burntTemperature_certified.1,burntTemperature_certified.2]
  have hds : 4/5 ≤ d+s ∧ d+s ≤ 1 := by
    dsimp [d,ignitionTemp]; constructor <;>
      linarith only [burntTemperature_certified.1,burntTemperature_certified.2,(abs_le.mp hs).1,(abs_le.mp hs).2]
  have pos : 0 < d := lt_of_lt_of_le (by norm_num : (0:ℝ)<4/5) hd.1
  have pos' : 0 < d+s := lt_of_lt_of_le (by norm_num : (0:ℝ)<4/5) hds.1
  have el : Real.exp (-(5/2:ℝ)) ≤ 1/8 :=
    by simpa using (expCheck_sound (I := NonemptyInterval.pure (-(5/2))) (J := ⟨(0,1/8),by decide +kernel⟩)
      (m := 8) (n := 16) (by decide +kernel) (x := (-(5/2):ℝ)) ⟨by norm_num,by norm_num⟩).2
  have expLip := (convex_Iic (-(5/2):ℝ)).norm_image_sub_le_of_norm_hasDerivWithin_le
    (fun t _ => (Real.hasDerivAt_exp t).hasDerivWithinAt) (C := (1/8:ℝ))
    (fun t ht => by rw [Real.norm_eq_abs,abs_of_pos (Real.exp_pos _)]; exact (Real.exp_le_exp.mpr ht).trans el)
    (x := -(5/2)/d) (y := -(5/2)/(d+s))
    ((div_le_iff₀ pos).2 (by linarith only [hd.2])) ((div_le_iff₀ pos').2 (by simpa only [mul_one] using mul_le_mul_of_nonpos_left hds.2 (by norm_num : -(5/2:ℝ) ≤ 0)))
  rw [show zndTemperature 0+s = ignitionTemp+(d+s) by dsimp [d]; ring]
  have hot₁ : ignitionTemp < ignitionTemp+(d+s) := by linarith only [pos']
  have hot₀ : ignitionTemp < zndTemperature 0 := sub_pos.mp pos
  simp only [ignition,if_pos hot₁,if_pos hot₀,add_sub_cancel_left,leftParam]
  change |Real.exp (-(5/2)/(d+s))-Real.exp (-(5/2)/d)| ≤ _
  have gap : -(5/2)/(d+s)- -(5/2)/d = (5/2)*s/(d*(d+s)) := by field_simp; ring
  simp only [Real.norm_eq_abs,gap,abs_div,abs_mul,abs_of_pos (mul_pos pos pos')] at expLip
  have denom := mul_le_mul hd.1 hds.1 (by norm_num : (0:ℝ) ≤ 4/5) pos.le
  have rat : |(5/2:ℝ)| *|s|/(d*(d+s)) ≤ 4*|s| := by
    rw [div_le_iff₀ (mul_pos pos pos')]
    rw [abs_of_pos (by norm_num : (0:ℝ)<5/2)]
    calc
      _ ≤ (4*((4/5)*(4/5)))*|s| := mul_le_mul_of_nonneg_right (by norm_num) (abs_nonneg s)
      _ = (4*|s|) *((4/5)*(4/5)) := by ring
      _ ≤ _ := mul_le_mul_of_nonneg_left denom (by positivity)
  simp only [abs_div,abs_of_pos (by norm_num : (0:ℝ)<5),abs_of_pos (by norm_num : (0:ℝ)<2)] at expLip rat
  linarith only [expLip,rat]

/-- Componentwise quadratic error for states in the directional tube. -/
theorem field_in_direction_tube {y : ProfilePoint} {r : ℝ} (hr : 0 ≤ r) (hs : r ≤ 1/1000000)
    (hy : ‖y‖ ≤ 23/20*r) (hu : |y 0| ≤ 3/10*r)
    (he : |y 1| ≤ 7/10*r) (hj : |y 3| ≤ 2/5*r) :
    ‖baseField y-baseMatrix y‖ ≤ 12*r^2 := by
  let v := zndVolume 0
  let p := gammaG*freshEnergy
  have v0 := burntVolume_certified
  have av : |2*v| ≤ 52/100 := by rw [abs_le]; dsimp [v]; constructor <;> linarith only [v0.1,v0.2]
  have ag : |3*v/2-1-p| ≤ 65/100 := by
    rw [abs_le]; dsimp [v,p,gammaG,freshEnergy]; constructor <;> linarith only [v0.1,v0.2]
  have yz := (norm_le_pi_norm y 2).trans hy
  change |y 2| ≤ _ at yz
  have yy : ‖y‖ ≤ 1/100 := by linarith only [hy,hs]
  have ig := ignition_diff (s := y 1) (by linarith only [he,hs])
  have uu := mul_le_mul hu hu (abs_nonneg _) (by positivity)
  have ue := mul_le_mul hu he (abs_nonneg _) (by positivity)
  have uz := mul_le_mul hu yz (abs_nonneg _) (by positivity)
  have uj := mul_le_mul hu hj (abs_nonneg _) (by positivity)
  have small : |y 0| ≤ 1/100 := by linarith only [hu,hs]
  have uuu := mul_le_mul uu small (abs_nonneg _) (by positivity)
  have smallj : |y 3| ≤ 1/100 := by linarith only [hj,hs]
  have uuj := mul_le_mul uu smallj (abs_nonneg _) (by positivity)
  let q := y 0*y 0
  let f := 20*((2*v)*(y 0*y 3)+q*y 3)
  have flux : |f| ≤ 13/10*r^2 := by
    dsimp [f,q]
    rw [abs_mul,abs_of_pos (by norm_num : (0:ℝ)<20)]
    apply (mul_le_mul_of_nonneg_left (abs_add_le _ _) (by norm_num : (0:ℝ)≤20)).trans
    simp only [abs_mul]
    rw [abs_mul] at av
    nlinarith only [uuj,mul_le_mul av uj (mul_nonneg (abs_nonneg _) (abs_nonneg _)) (by norm_num : (0:ℝ)≤52/100)]
  have fq : baseField y-baseMatrix y=burntRemainder leftParam y := by
    unfold baseField baseMatrix burntRemainder
    rw [burntJacobian_derivative]
  rw [fq,expansion leftParam yy]
  apply (pi_norm_le_iff_of_nonneg (by positivity)).2
  intro k
  fin_cases k
  · change |-20*(y 0*y 0)| ≤ _
    simp only [abs_mul,abs_neg,abs_of_pos (by norm_num : (0:ℝ)<20)]; nlinarith only [uu,sq_nonneg r]
  · change |20*((3*v/2-1-p)*q-y 0*y 1-heat*(y 0*y 2+y 0*y 3)+q*y 0/2)| ≤ _
    have a := norm_sub_le ((3*v/2-1-p)*q) (y 0*y 1)
    have b := norm_sub_le ((3*v/2-1-p)*q-y 0*y 1) (heat*(y 0*y 2+y 0*y 3))
    have c := abs_add_le ((3*v/2-1-p)*q-y 0*y 1-heat*(y 0*y 2+y 0*y 3)) (q*y 0/2)
    have d := abs_add_le (y 0*y 2) (y 0*y 3)
    simp only [Real.norm_eq_abs,abs_mul,abs_div,abs_of_pos (by norm_num : (0:ℝ)<2),abs_of_pos (by norm_num : (0:ℝ)<20),q,show |heat|=(31/50:ℝ) by norm_num [heat]] at a b c d ⊢

    nlinarith only [a,b,c,d,ue,uz,uj,uuu,mul_le_mul ag uu
      (mul_nonneg (abs_nonneg _) (abs_nonneg _)) (by norm_num : (0:ℝ)≤65/100)]
  · exact flux.trans (by nlinarith only [sq_nonneg r])
  · change |rate leftParam*((ignition leftParam (zndTemperature 0+y 1)-ignition leftParam (zndTemperature 0))*y 2)-f| ≤ _
    rw [← Real.norm_eq_abs]
    apply (norm_sub_le _ _).trans
    simp only [Real.norm_eq_abs,abs_mul]
    have a := mul_le_mul ig yz (abs_nonneg _) (by positivity)
    have b := mul_le_mul_of_nonneg_right (show |y 1|/2 ≤ (7/10*r)/2 by linarith only [he])
      (show 0 ≤ 23/20*r by positivity)
    nlinarith only [flux,mul_le_mul rate_abs (a.trans b)
      (mul_nonneg (abs_nonneg _) (abs_nonneg _)) (by norm_num : (0:ℝ)≤10)]

#print axioms field_in_direction_tube
end HopfSpec.TransitionQuarter
