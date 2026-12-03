import LeftArcRemainder

noncomputable section
open Set
namespace HopfSpec.LeftArc

/-- Operator coefficients of the Taylor polynomial of the linear IVP. -/
def baseTaylorCoeff : ℕ → StateOperator
  | 0 => ContinuousLinearMap.id ℝ ProfilePoint
  | n+1 => (((n:ℝ)+1)⁻¹) • baseMatrix.comp (baseTaylorCoeff n)

def baseTaylor : ℕ → ℝ → StateOperator
  | 0, _ => ContinuousLinearMap.id ℝ ProfilePoint
  | n+1,t => baseTaylor n t + t^(n+1) • baseTaylorCoeff (n+1)

private theorem poly_initial (n : ℕ) : baseTaylor n 0=ContinuousLinearMap.id ℝ ProfilePoint := by
  induction n with
  | zero => rfl
  | succ n ih => simp [baseTaylor,ih]

private theorem coeff_size (n : ℕ) (h : ProfilePoint) :
    ‖baseTaylorCoeff n h‖ ≤ (16^n / (n.factorial:ℝ))*‖h‖ := by
  induction n with
  | zero => simp [baseTaylorCoeff]
  | succ n ih =>
    change ‖(((n:ℝ)+1)⁻¹) • (baseMatrix (baseTaylorCoeff n h))‖ ≤ _
    rw [norm_smul,Real.norm_eq_abs,abs_of_nonneg (by positivity)]
    have est := mul_le_mul_of_nonneg_left
      ((baseMatrix.le_opNorm _).trans (mul_le_mul baseMatrix_bound ih (norm_nonneg _) (by norm_num)))
      (show 0≤((n:ℝ)+1)⁻¹ by positivity)
    refine est.trans_eq ?_
    rw [Nat.factorial_succ,Nat.cast_mul,Nat.cast_succ,pow_succ]
    simp only [div_eq_mul_inv,mul_inv_rev]
    ring

private theorem poly_derivative (n : ℕ) (h : ProfilePoint) (t : ℝ) :
    HasDerivAt (fun s => baseTaylor n s h)
      (baseMatrix (baseTaylor n t h) - baseMatrix (t^n • baseTaylorCoeff n h)) t := by
  induction n with
  | zero => simpa only [baseTaylor,baseTaylorCoeff,pow_zero,one_smul,sub_self] using
      (hasDerivAt_const t h)
  | succ n ih =>
    have v := ((hasDerivAt_pow (n+1) t).smul_const (baseTaylorCoeff (n+1) h))
    have coeff : ((n:ℝ)+1) • baseTaylorCoeff (n+1) h=baseMatrix (baseTaylorCoeff n h) := by
      change ((n:ℝ)+1) • ((((n:ℝ)+1)⁻¹) • (baseMatrix (baseTaylorCoeff n h))) = _
      rw [smul_smul,mul_inv_cancel₀ (by positivity),one_smul]
    have scale : (((n:ℝ)+1)*t^n) • baseTaylorCoeff (n+1) h =
        baseMatrix (t^n • baseTaylorCoeff n h) := by
      rw [mul_comm,←smul_smul,coeff,map_smul]
    convert ih.add v using 1
    simp only [baseTaylor,ContinuousLinearMap.add_apply,ContinuousLinearMap.smul_apply,
      map_add,add_sub_cancel_right,Nat.succ_sub_one,Nat.cast_succ,scale,sub_add_cancel]

/-- Uniform bound for any degree and any time in the quarter interval. -/
theorem baseTaylor_error {L : ℝ → StateOperator}
    (l0 : L 0=ContinuousLinearMap.id ℝ ProfilePoint)
    (leq : ∀ h, solvesOn (fun _ => baseMatrix) (fun s => L s h) 0 1)
    (n : ℕ) {t : ℝ} (ht : t∈quarter) :
    ‖L t-baseTaylor n t‖ ≤ 64*(4^n/(n.factorial:ℝ)) := by
  apply ContinuousLinearMap.opNorm_le_bound _ (by positivity)
  intro h
  have hu s (_hs : s∈quarter) := (poly_derivative n h s).hasDerivWithinAt (s:=quarter)
  have g := compare_linear (u:=fun s => baseTaylor n s h) (v:=fun s => L s h)
    (ε:=(16*(4^n/(n.factorial:ℝ)))*‖h‖) (by positivity) hu (leq h)
    (by simp only [poly_initial,l0]) (fun s hs => ?_) ht
  · change ‖L t h - baseTaylor n t h‖≤_
    rw [norm_sub_rev]
    exact g.trans_eq (by ring)
  · rw [show (baseMatrix ((baseTaylor n s) h) - baseMatrix (s ^ n • (baseTaylorCoeff n) h)) -
        baseMatrix ((baseTaylor n s) h) = -(baseMatrix (s ^ n • (baseTaylorCoeff n) h)) by abel,norm_neg]
    have mag : ‖s^n • baseTaylorCoeff n h‖≤((1/4:ℝ)^n)*((16^n/(n.factorial:ℝ))*‖h‖) := by
      rw [norm_smul,Real.norm_eq_abs,abs_of_nonneg (pow_nonneg hs.1 _)]
      exact mul_le_mul (pow_le_pow_left₀ hs.1 hs.2 _) (coeff_size n h) (norm_nonneg _) (by positivity)
    have full := (baseMatrix.le_opNorm _).trans
      (mul_le_mul baseMatrix_bound mag (norm_nonneg _) (by norm_num))
    refine full.trans_eq ?_
    have powprod : (1/4:ℝ)^n*16^n=4^n := by rw [←mul_pow]; norm_num
    calc _ = 16*((1/4:ℝ)^n*16^n)/(n.factorial:ℝ)*‖h‖ := by ring
         _ = _ := by rw [powprod]; ring

theorem quarter_taylor_error {L : ℝ → StateOperator}
    (l0 : L 0=ContinuousLinearMap.id ℝ ProfilePoint)
    (leq : ∀ h, solvesOn (fun _ => baseMatrix) (fun s => L s h) 0 1) :
    ‖L (1/4)-baseTaylor 40 (1/4)‖≤1/10^20 := by
  exact (baseTaylor_error l0 leq 40 (show (1/4:ℝ)∈quarter from ⟨by norm_num,le_rfl⟩)).trans
    (by norm_num [Nat.factorial])

#print axioms baseTaylor_error
#print axioms quarter_taylor_error
end HopfSpec.LeftArc
