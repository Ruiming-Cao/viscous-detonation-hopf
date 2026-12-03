import Round2wChemical
import Round2wEncoded

noncomputable section
open Set Metric
namespace HopfSpec.VolumeFlow.Warm

private def proj (i : Fin 4) : ProfilePoint →L[ℝ] ℝ := ContinuousLinearMap.proj i
private def fuel (x : ProfilePoint) := x 2-x 3

theorem source_jac (x h : ProfilePoint) :
    fderiv ℝ source x h = chemSlope (x 1)*h 1*(x 2-x 3) + chemRate (x 1)*(h 2-h 3) := by
  have dr := (chemRate_hasDerivAt (x 1)).hasFDerivAt.comp x (proj 1).hasFDerivAt
  have df := (proj 2).hasFDerivAt.sub (proj 3).hasFDerivAt (x:=x)
  have ds := dr.mul df
  change HasFDerivAt source _ x at ds
  rw [ds.fderiv]
  simp [proj,ContinuousLinearMap.smulRight_apply,smul_eq_mul]
  ring

private theorem T_cap {x : ProfilePoint} (hx : x∈window) : x 1 ≤ 8/25 := hx.2 1

private theorem fuel_cap {x : ProfilePoint} (hx : x∈window) : |fuel x|≤2 := by
  have lo : (49/50:ℝ) ≤ x 2 := hx.1 2
  have hi : x 2 ≤ 51/50 := hx.2 2
  have jlo : (-1/100:ℝ)≤x 3 := hx.1 3
  have jhi : x 3≤3/20 := hx.2 3
  dsimp [fuel]; exact abs_le.mpr ⟨by linarith,by linarith⟩

private theorem fsize (h : ProfilePoint) : |fuel h|≤2*‖h‖ := by
  have a : |h 2|≤‖h‖ := norm_le_pi_norm h 2
  have b : |h 3|≤‖h‖ := norm_le_pi_norm h 3
  exact (abs_sub (h 2) (h 3)).trans (by linarith only [a,b])

theorem source_deriv_bound {x : ProfilePoint} (hx : x∈window) (h : ProfilePoint) :
    |fderiv ℝ source x h| ≤ 1*‖h‖ := by
  rw [source_jac]
  have t := T_cap hx
  have one := mul_le_mul (mul_le_mul (chemSlope_bound t) (norm_le_pi_norm h 1) (abs_nonneg _) (by norm_num))
    (fuel_cap hx) (abs_nonneg _) (by positivity)
  simp only [Real.norm_eq_abs] at one
  have two := mul_le_mul (chemRate_bound t) (fsize h) (abs_nonneg _) (by norm_num)
  calc
    _ ≤ |chemSlope (x 1)| * |h 1| * |fuel x| + |chemRate (x 1)| * |fuel h| := by
      simpa only [abs_mul,fuel] using abs_add_le (chemSlope (x 1)*h 1*(x 2-x 3)) (chemRate (x 1)*(h 2-h 3))
    _ ≤ _ := by linarith only [one,two,norm_nonneg h]

theorem source_deriv_diff {x y : ProfilePoint} (hx : x∈window) (hy : y∈window) (h : ProfilePoint) :
    |fderiv ℝ source x h - fderiv ℝ source y h| ≤ 5*‖x-y‖*‖h‖ := by
  have de : |x 1-y 1|≤‖x-y‖ := norm_le_pi_norm (x-y) 1
  have fxy : |fuel x - fuel y|≤2*‖x-y‖ := by
    convert fsize (x-y) using 2; dsimp [fuel]; ring
  have slope := (chemSlope_lip (T_cap hx) (T_cap hy)).trans (mul_le_mul_of_nonneg_left de (by norm_num))
  have rate := (chemRate_lip (T_cap hx) (T_cap hy)).trans (mul_le_mul_of_nonneg_left de (by norm_num))
  have a := mul_le_mul (mul_le_mul slope (norm_le_pi_norm h 1) (abs_nonneg _) (by positivity))
    (fuel_cap hx) (abs_nonneg _) (by positivity)
  have b := mul_le_mul (mul_le_mul (chemSlope_bound (T_cap hy)) (norm_le_pi_norm h 1) (abs_nonneg _) (by norm_num))
    fxy (abs_nonneg _) (by positivity)
  simp only [Real.norm_eq_abs] at a b
  have c := mul_le_mul rate (fsize h) (abs_nonneg _) (by positivity)
  let A := (chemSlope (x 1)-chemSlope (y 1))*h 1*fuel x
  let B := chemSlope (y 1)*h 1*(fuel x-fuel y)
  let C := (chemRate (x 1)-chemRate (y 1))*fuel h
  have alg : fderiv ℝ source x h-fderiv ℝ source y h=A+B+C := by
    rw [source_jac,source_jac]; dsimp [A,B,C,fuel]; ring
  rw [alg]
  have ab:=abs_add_le A B; have abc:=abs_add_le (A+B) C
  dsimp only [A,B,C] at ab abc
  simp only [abs_mul] at ab abc
  have budget : 0 ≤ ‖x-y‖*‖h‖ := mul_nonneg (norm_nonneg _) (norm_nonneg _)
  dsimp only [A,B,C]; linarith only [ab,abc,a,b,c,budget]

theorem chem_jac (x h : ProfilePoint) : fderiv ℝ chem x h =
    ![0,0,fderiv ℝ source x h,fderiv ℝ source x h] := by
  have a : HasFDerivAt chem (ContinuousLinearMap.pi
      ![(0 : ProfilePoint →L[ℝ] ℝ),0,fderiv ℝ source x,fderiv ℝ source x]) x := by
    apply hasFDerivAt_pi.mpr
    intro k; fin_cases k <;> first | exact hasFDerivAt_const _ _ |
      exact (source_smooth.differentiable (by simp) x).hasFDerivAt
  rw [a.fderiv]; ext k; fin_cases k <;> rfl

theorem chem_deriv_bound {x : ProfilePoint} (hx : x∈window) (h : ProfilePoint) :
    ‖fderiv ℝ chem x h‖≤‖h‖ := by
  rw [chem_jac]
  have a := source_deriv_bound hx h
  rw [one_mul] at a
  apply (pi_norm_le_iff_of_nonneg (norm_nonneg _)).mpr
  intro k; fin_cases k <;> first | exact a | simp

theorem chem_deriv_diff {x y : ProfilePoint} (hx : x∈window) (hy : y∈window) (h : ProfilePoint) :
    ‖fderiv ℝ chem x h-fderiv ℝ chem y h‖≤5*‖x-y‖*‖h‖ := by
  rw [chem_jac,chem_jac]
  have b : 0≤5*‖x-y‖*‖h‖ := by positivity
  have a := source_deriv_diff hx hy h
  apply (pi_norm_le_iff_of_nonneg b).mpr
  intro k; fin_cases k <;> first | exact a | simpa using b

#print axioms source_jac
#print axioms source_deriv_bound
#print axioms source_deriv_diff
#print axioms chem_deriv_bound
#print axioms chem_deriv_diff
end HopfSpec.VolumeFlow.Warm
