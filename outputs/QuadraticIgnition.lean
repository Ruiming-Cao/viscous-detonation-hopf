import QuadraticCoefficients

noncomputable section
namespace HopfSpec.QuadraticField

/-- A quantitative first-order Taylor bound for the real hot-branch ignition law. -/
theorem ignition_taylor {e : ℝ} (he : |e|≤1/100) :
    |ignition leftParam (zndTemperature 0+e)-ignition leftParam (zndTemperature 0)-slope*e|
      ≤ 3*|e|^2 := by
  have hd : 4/5 ≤ gap := by unfold gap ignitionTemp; linarith only [burntTemperature_certified.1]
  have hde : 4/5 ≤ gap+e := by
    unfold gap ignitionTemp; linarith only [burntTemperature_certified.1,(abs_le.mp he).1]
  have hp : 0<gap := lt_of_lt_of_le (by norm_num : (0:ℝ)<4/5) hd
  have hpe : 0<gap+e := lt_of_lt_of_le (by norm_num : (0:ℝ)<4/5) hde
  have p2 := mul_le_mul hd hde (by norm_num : (0:ℝ)≤4/5) hp.le
  have p3 := mul_le_mul_of_nonneg_left p2 hp.le
  let z := (5/2:ℝ)*e/(gap*(gap+e))
  have z1 : |z|≤4*|e| := by
    rw [show |z|=(5/2)*|e|/(gap*(gap+e)) by
      dsimp [z]; rw [abs_div,abs_mul,abs_of_pos (mul_pos hp hpe),abs_of_pos (by norm_num : (0:ℝ)<5/2)],
      div_le_iff₀ (mul_pos hp hpe)]
    have c : 5/2 ≤ 4*(gap*(gap+e)) := by linarith only [p2]
    calc _ ≤ _ := mul_le_mul_of_nonneg_right c (abs_nonneg e)
         _ = _ := by ring
  have den : 0<gap^2*(gap+e) := mul_pos (sq_pos_of_pos hp) hpe
  have z2 : |z-(5/2)*e/gap^2|≤5*|e|^2 := by
    have iden : z-(5/2)*e/gap^2 = -(5/2)*e^2/(gap^2*(gap+e)) := by
      dsimp [z]; field_simp [hp.ne',hpe.ne']; ring
    rw [iden,abs_div,abs_mul,abs_of_pos den,abs_neg,abs_of_pos (by norm_num : (0:ℝ)<5/2),
      abs_of_nonneg (sq_nonneg e),sq_abs,div_le_iff₀ den]
    have g3 : (4/5:ℝ)*(4/5)*(4/5) ≤ gap^2*(gap+e) := by
      calc _ ≤ gap*((4/5)*(4/5)) := by nlinarith only [hd]
           _ ≤ gap^2*(gap+e) := by nlinarith only [p3]
    have c : (5/2:ℝ) ≤ 5*(gap^2*(gap+e)) := by linarith only [g3]
    calc _ ≤ _ := mul_le_mul_of_nonneg_right c (sq_nonneg e)
         _ = _ := by ring
  have exponent : -(5/2)/(gap+e)= -(5/2)/gap+z := by
    dsimp [z]; field_simp [hp.ne',hpe.ne']; ring
  have identity : ignition leftParam (zndTemperature 0+e) =
      ignition leftParam (zndTemperature 0)*Real.exp z := by
    have h0 : ignitionTemp<zndTemperature 0 := sub_pos.mp hp
    have h1 : ignitionTemp<zndTemperature 0+e := by dsimp [gap] at hpe; linarith
    rw [ignition,if_pos h1,ignition,if_pos h0]
    change Real.exp (-(5/2)/(zndTemperature 0+e-ignitionTemp))=_
    rw [show zndTemperature 0+e-ignitionTemp=gap+e by unfold gap; ring,exponent,Real.exp_add]
    rfl
  have first := Real.abs_exp_sub_one_sub_id_le (x:=z) (by linarith only [z1,he])
  have zsq : z^2 ≤ 16*|e|^2 := by
    have := pow_le_pow_left₀ (abs_nonneg z) z1 2
    rw [sq_abs] at this
    nlinarith only [this]
  have err := (abs_add_le (Real.exp z-1-z) (z-(5/2)*e/gap^2)).trans (add_le_add (first.trans zsq) z2)
  have iden : ignition leftParam (zndTemperature 0+e)-ignition leftParam (zndTemperature 0)-slope*e =
      ignition leftParam (zndTemperature 0)*((Real.exp z-1-z)+(z-(5/2)*e/gap^2)) := by
    rw [identity]; unfold slope leftParam; ring
  rw [iden,abs_mul]
  exact (mul_le_mul ignition_small err (abs_nonneg _) (by norm_num)).trans (by nlinarith only [sq_nonneg |e|])

#print axioms ignition_taylor
end HopfSpec.QuadraticField
