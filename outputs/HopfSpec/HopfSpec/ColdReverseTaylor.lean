import HopfSpec.ColdReverseField

noncomputable section
open Set Metric
namespace HopfSpec

/-- Coefficients of the linear flow polynomial. The nonlinear defect is estimated separately. -/
def reverseCoeff (b : TailCoord) : ℕ → TailCoord
  | 0 => b
  | n+1 => ((n:ℝ)+1)⁻¹ • reverseColdLinear (reverseCoeff b n)

def reversePolynomial (b : TailCoord) : ℕ → ℝ → TailCoord
  | 0, _ => b
  | n+1, s => reversePolynomial b n s + s^(n+1) • reverseCoeff b (n+1)

theorem reverse_polynomial_zero (b : TailCoord) (n : ℕ) : reversePolynomial b n 0=b := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [reversePolynomial,zero_pow (Nat.succ_ne_zero n),zero_smul,add_zero,ih]

theorem reverse_coefficient_bound (b : TailCoord) (n : ℕ) :
    ‖reverseCoeff b n‖ ≤ (24:ℝ)^n/(n.factorial:ℝ)*‖b‖ := by
  induction n with
  | zero => simp [reverseCoeff]
  | succ n ih =>
    have h : 0 < (n:ℝ)+1 := by positivity
    have f : (n.factorial:ℝ) ≠ 0 := by positivity
    rw [reverseCoeff,norm_smul,Real.norm_eq_abs,abs_of_pos (inv_pos.mpr h)]
    calc
      _ ≤ ((n:ℝ)+1)⁻¹*(24*((24:ℝ)^n/n.factorial*‖b‖)) :=
        mul_le_mul_of_nonneg_left ((reverse_linear_bound _).trans (by gcongr)) (inv_nonneg.mpr h.le)
      _ = _ := by rw [Nat.factorial_succ,pow_succ]; push_cast; field_simp; ring

theorem reverse_polynomial_deriv (b : TailCoord) (n : ℕ) (s : ℝ) :
    HasDerivAt (reversePolynomial b n)
      (reverseColdLinear (reversePolynomial b n s)-s^n • reverseColdLinear (reverseCoeff b n)) s := by
  induction n with
  | zero => simpa [reversePolynomial,reverseCoeff] using (hasDerivAt_const s b)
  | succ n ih =>
    have powD : HasDerivAt (fun x : ℝ => x^(n+1)) (((n:ℝ)+1)*s^n) s := by
      simpa using (hasDerivAt_pow (n+1) s)
    have iden : (((n:ℝ)+1)*s^n) • reverseCoeff b (n+1)=s^n • reverseColdLinear (reverseCoeff b n) := by
      rw [reverseCoeff,smul_smul]
      congr 1
      field_simp
    have dd := ih.add (powD.smul_const (reverseCoeff b (n+1)))
    rw [iden] at dd
    simpa only [reversePolynomial,map_add,map_smul,sub_add_cancel,add_sub_cancel_right] using dd

private theorem degree_six_defect {b : TailCoord} (hb : ‖b‖ ≤ 1/10^8)
    {s : ℝ} (hs : s ∈ Icc 0 reverseColdTime) :
    ‖s^6 • reverseColdLinear (reverseCoeff b 6)‖ ≤ 65/10^15 := by
  rw [norm_smul,Real.norm_eq_abs,abs_of_nonneg (pow_nonneg hs.1 6)]
  have coeff := (reverse_coefficient_bound b 6).trans
    (mul_le_mul_of_nonneg_left hb (by positivity))
  have h := mul_le_mul (pow_le_pow_left₀ hs.1 hs.2 6)
    ((reverse_linear_bound _).trans (mul_le_mul_of_nonneg_left coeff (by norm_num)))
    (norm_nonneg _) (pow_nonneg (by norm_num [reverseColdTime]) 6)
  exact h.trans (by norm_num [reverseColdTime,Nat.factorial])

/-- The same polynomial and error hold for every input in the small ball.
The maximum defect argument uses only values of the actual nonlinear solution
inside the elementary Picard tube. -/
theorem reverse_taylor_enclosure {b : TailCoord} {u : ℝ → TailCoord} (hb : ‖b‖ ≤ 1/10^8)
    (start : u 0=b) (ode : solvesOn (fun _ x => -coldField x) u 0 reverseColdTime)
    (tube : ∀ t ∈ Icc 0 reverseColdTime, ‖u t‖ ≤ 2/10^8) :
    ∀ t ∈ Icc 0 reverseColdTime, ‖u t-reversePolynomial b 6 t‖ ≤ 12/10^16 := by
  let e t := u t-reversePolynomial b 6 t
  let de t := reverseColdLinear (e t)+reverseColdRemainder (u t)+
    t^6 • reverseColdLinear (reverseCoeff b 6)
  have derivative (t) (ht : t ∈ Icc 0 reverseColdTime) : HasDerivWithinAt e (de t) (Icc 0 reverseColdTime) t := by
    have d := (ode t ht).sub (reverse_polynomial_deriv b 6 t).hasDerivWithinAt
    change HasDerivWithinAt e (-coldField (u t)-_) _ t at d
    convert d using 1
    dsimp only [de,e]
    rw [map_sub,reverse_field_split]
    abel
  have h0 : (0:ℝ) ∈ Icc 0 reverseColdTime := ⟨le_rfl,by norm_num [reverseColdTime]⟩
  have e0 : e 0=0 := by simp [e,start,reverse_polynomial_zero]
  obtain ⟨s,hs,m⟩ := isCompact_Icc.exists_isMaxOn ⟨0,h0⟩
    (show ContinuousOn (fun t => ‖e t‖) (Icc 0 reverseColdTime) from
      (show ContinuousOn e _ from fun t ht => (derivative t ht).continuousWithinAt).norm)
  have dom (t) (ht : t ∈ Icc 0 reverseColdTime) : ‖e t‖ ≤ ‖e s‖ := isMaxOn_iff.mp m t ht
  have bound (t) (ht : t ∈ Icc 0 reverseColdTime) : ‖de t‖ ≤ 24*‖e s‖+89/10^15 := by
    have nl := reverse_remainder_bound (by norm_num) (tube t ht)
    have lin := (reverse_linear_bound (e t)).trans (mul_le_mul_of_nonneg_left (dom t ht) (by norm_num))
    have d := degree_six_defect hb ht
    linarith only [norm_add_le (reverseColdLinear (e t)+reverseColdRemainder (u t))
      (t^6 • reverseColdLinear (reverseCoeff b 6)),norm_add_le (reverseColdLinear (e t)) (reverseColdRemainder (u t)),lin,nl,d]
  have bnd := (convex_Icc (0:ℝ) reverseColdTime).norm_image_sub_le_of_norm_hasDerivWithin_le
    derivative bound h0 hs
  rw [e0,sub_zero,Real.norm_eq_abs,sub_zero,abs_of_nonneg hs.1] at bnd
  have bnd' := bnd.trans (mul_le_mul_of_nonneg_left hs.2 (by positivity))
  intro t ht
  exact (dom t ht).trans (by dsimp [reverseColdTime] at bnd'; linarith only [bnd'])

end HopfSpec
