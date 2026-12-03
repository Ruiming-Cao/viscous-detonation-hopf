import Round2sHotLip

noncomputable section
namespace HopfSpec.VolumeFlow

/-- The polynomial source replaces only the reaction term of the physical field. -/
def fittedField (k E : ℝ) (w : ProfilePoint) : ProfilePoint :=
  coldField w + ![0,0,0,k*E*w 2]

private theorem hot_ignition {w : ProfilePoint} (hw : InPhysicalWindow w) :
    |ignition leftParam (w 1)| ≤ 6/10^5 := by
  have hh := hw.2.1.2
  unfold ignition
  split_ifs with h
  · rw [abs_of_pos (Real.exp_pos _)]
    have ex : -leftParam/(w 1-ignitionTemp) ≤ -(49/5) := by
      apply (div_le_iff₀ (sub_pos.mpr h)).mpr
      norm_num [ignitionTemp,leftParam] at *; linarith only [hh]
    apply (Real.exp_le_exp.mpr ex).trans
    have chk : expCheck (NonemptyInterval.pure (49/50)) (igInterval (53/20) 3) 2 9=true := by decide +kernel
    have hu := (expCheck_sound chk (x:=((49/50:ℚ):ℝ)) ⟨le_rfl,le_rfl⟩).1
    norm_num [igInterval] at hu
    rw [Real.exp_neg,←one_div]
    have lo : (53/20:ℝ)^10 ≤ Real.exp (49/5) := by
      rw [show (49/5:ℝ)=(10:ℕ)*(49/50) by norm_num,Real.exp_nat_mul]
      exact pow_le_pow_left₀ (by norm_num) hu 10
    exact (one_div_le_one_div_of_le (by positivity) lo).trans (by norm_num)
  · norm_num

theorem hot_fitted_defect {w : ProfilePoint} (hw : InPhysicalWindow w) {k E : ℝ}
    (cal : |rate leftParam-k|≤49/10^21) (chem : |ignition leftParam (w 1)-E|≤1/10^25) :
    ‖profileField leftParam w-fittedField k E w‖≤9/((2:ℝ)*10^24) := by
  have zlo:=hw.2.2.1.1; have zhi:=hw.2.2.1.2; have jlo:=hw.2.2.2.1; have jhi:=hw.2.2.2.2
  have z : |w 2|≤103/100 := abs_le.mpr ⟨by linarith only [zlo,jhi],by linarith only [zhi,jlo]⟩
  have rk0 := LeftArc.calibrated_rate_mem
  norm_num [encloses,BurntTightInputs.rateBox] at rk0
  have rk : |k|≤10 := abs_le.mpr ⟨by linarith only [rk0.1,(abs_le.mp cal).2],by linarith only [rk0.2,(abs_le.mp cal).1]⟩
  have hb := hot_ignition hw
  have b1 := mul_le_mul cal hb (abs_nonneg _) (by norm_num : (0:ℝ)≤49/10^21)
  have b2 := mul_le_mul rk chem (abs_nonneg _) (by norm_num : (0:ℝ)≤10)
  let a:=ignition leftParam (w 1)
  have bs : |rate leftParam*a-k*E|≤49/10^21*(6/10^5)+10*(1/10^25) := by
    rw [show rate leftParam*a-k*E=(rate leftParam-k)*a+k*(a-E) by ring]
    apply (abs_add_le ..).trans
    simpa only [abs_mul,a] using add_le_add b1 b2
  have fin : |(rate leftParam*a-k*E)*w 2|≤9/((2:ℝ)*10^24) := by
    rw [abs_mul]
    exact (mul_le_mul bs z (abs_nonneg _) (by positivity)).trans (by norm_num)
  have vf : profileField leftParam w-fittedField k E w= ![0,0,0,(rate leftParam*a-k*E)*w 2] := by
    funext i; fin_cases i
    · change profileField leftParam w 0-(profileField leftParam w 0-0+0)=0; ring
    · change profileField leftParam w 1-(profileField leftParam w 1-0+0)=0; ring
    · change profileField leftParam w 2-(profileField leftParam w 2-0+0)=0; ring
    · change profileField leftParam w 3-(profileField leftParam w 3-(rate leftParam*a*w 2)+k*E*w 2)=_; change _=(rate leftParam*a-k*E)*w 2; ring
  rw [vf]
  apply (pi_norm_le_iff_of_nonneg (by positivity : (0:ℝ)≤9/(2*10^24))).mpr
  intro i; fin_cases i
  · change ‖(0:ℝ)‖≤_; norm_num
  · change ‖(0:ℝ)‖≤_; norm_num
  · change ‖(0:ℝ)‖≤_; norm_num
  · exact fin

#print axioms hot_fitted_defect
end HopfSpec.VolumeFlow
