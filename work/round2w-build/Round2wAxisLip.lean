import Round2wTwoFlows
import Round2wEncoded
import Round2vThreshold

noncomputable section
open Set Metric
namespace HopfSpec.VolumeFlow.Warm
open TransitionNodes MixedReport PhysicalMatching
open private encoded_le decoded_le encoded_axis from Round2vColdSecant

def ShiftBound : Prop := ∀ x∈window, ∀ h : ProfilePoint,
  ‖fderiv ℝ G x h+(20:ℝ) • h‖≤32*‖h‖

def JacobianLip : Prop := ∀ x∈window, ∀ y∈window, ∀ h : ProfilePoint,
  ‖fderiv ℝ G x h-fderiv ℝ G y h‖≤300*‖x-y‖*‖h‖

private theorem drift_bound (shift : ShiftBound) {x y : ProfilePoint} (hx : x∈window) (hy : y∈window) :
    ‖G x-G y+(20:ℝ) • (x-y)‖≤32*‖x-y‖ := by
  let F (z : ProfilePoint) := G z+(20:ℝ) • z
  have d (z : ProfilePoint) : HasFDerivAt F
      (fderiv ℝ G z+(20:ℝ) • ContinuousLinearMap.id ℝ ProfilePoint) z :=
    ((smooth.differentiable (by simp) z).hasFDerivAt).add ((hasFDerivAt_id z).const_smul (20:ℝ))
  have b : LipschitzOnWith 32 F window := (convex_Icc lower upper).lipschitzOnWith_of_nnnorm_fderiv_le
    (fun z _ => (d z).differentiableAt) (fun z hz => NNReal.coe_le_coe.mp (by
      rw [(d z).fderiv]
      exact ContinuousLinearMap.opNorm_le_bound _ (by norm_num) (shift z hz)))
  have h:=b.dist_le_mul x hx y hy
  rw [dist_eq_norm,dist_eq_norm] at h
  change ‖(G x+(20:ℝ) • x)-(G y+(20:ℝ) • y)‖≤32*‖x-y‖ at h
  rwa [smul_sub,show G x-G y+((20:ℝ) • x-(20:ℝ) • y)=(G x+(20:ℝ) • x)-(G y+(20:ℝ) • y) by abel]

private theorem exp6 : Real.exp (2*12*(1/4:ℝ))≤405 := by
  have chk : expCheck (NonemptyInterval.pure 1) (igInterval 2 (68/25)) 2 9=true := by decide +kernel
  have h := (expCheck_sound chk (x:=((1:ℚ):ℝ)) ⟨le_rfl,le_rfl⟩).2
  norm_num [igInterval] at h
  rw [show (2*12*(1/4:ℝ))=(6:ℕ)*1 by norm_num, Real.exp_nat_mul]
  exact (pow_le_pow_left₀ (Real.exp_pos _).le h 6).trans (by norm_num)

/-- A single pair of bounds on the full field controls all sixteen physical columns. -/
theorem endpoint_axis_lipschitz (shift : ShiftBound) (lip : JacobianLip) (i l : Fin 4)
    {x y : ProfilePoint}
    (hx : ‖x-center (tailNode i)‖≤(radius (tailNode i):ℝ))
    (hy : ‖y-center (tailNode i)‖≤(radius (tailNode i):ℝ)) :
    ‖fderiv ℝ (physicalEndpoints (fourArc i)) x (axis l)-
      fderiv ℝ (physicalEndpoints (fourArc i)) y (axis l)‖ ≤121500*‖x-y‖ := by
  let X (s : ℝ) := encode (trajectory s x)
  let Y (s : ℝ) := encode (trajectory s y)
  let U (s : ℝ) := Cold.E (variationColumn x (axis l) s)
  let V (s : ℝ) := Cold.E (variationColumn y (axis l) s)
  have x0 : X 0=encode x := congrArg encode (last_four_valid i hx).1
  have y0 : Y 0=encode y := congrArg encode (last_four_valid i hy).1
  have u0 : U 0=Cold.E (axis l) := congrArg Cold.E (variation_column_ode i hx (axis l)).1
  have v0 : V 0=Cold.E (axis l) := congrArg Cold.E (variation_column_ode i hy (axis l)).1
  have dg : ∀ a∈window, ∀ b∈window, ‖G a-G b+(20:ℝ) • (a-b)‖≤(20+12)*‖a-b‖ := by
    intro a ha b hb; norm_num; exact drift_bound shift ha hb
  have jg : ∀ a∈window, ∀ w, ‖fderiv ℝ G a w+(20:ℝ) • w‖≤(20+12)*‖w‖ := by
    intro a ha w; norm_num; exact shift a ha w
  have b:=two_flow_tangent (X:=X) (Y:=Y) (U:=U) (V:=V) (μ:=12) (H:=300)
    (by norm_num) (by norm_num) (encoded_state i hx) (encoded_state i hy)
    (encoded_tangent i hx _) (encoded_tangent i hy _) (fun _ h => in_window i hx h)
    (fun _ h => in_window i hy h) (u0.trans v0.symm) dg jg lip (right_mem_Icc.mpr (by norm_num))
  rw [x0,y0,v0] at b
  have enc : encode x-encode y=Cold.E (x-y) := by
    rw [Cold.E_apply]; funext k; fin_cases k <;> simp [encode]; ring
  rw [enc] at b
  have he:=mul_le_mul (mul_le_mul_of_nonneg_left (encoded_le (x-y)) (by norm_num : (0:ℝ)≤300))
    (encoded_axis l) (norm_nonneg _) (by positivity)
  have d:=mul_le_mul exp6 (mul_le_mul_of_nonneg_left he (by norm_num : (0:ℝ)≤1/4))
    (by positivity) (by norm_num : (0:ℝ)≤405)
  simp only [four_endpoint_column]
  apply (decoded_le _).trans
  rw [map_sub]
  change 2*‖U (1/4)-V (1/4)‖≤_
  linarith only [b.trans d]

theorem threshold_axis_lip (shift : ShiftBound) (lip : JacobianLip) (l : Fin 4) : ThresholdAxisLip l := by
  intro x y hx hy
  exact (endpoint_axis_lipschitz shift lip 1 l hx hy).trans
    (mul_le_mul_of_nonneg_right (by norm_num) (norm_nonneg _))

#print axioms endpoint_axis_lipschitz
#print axioms threshold_axis_lip
end HopfSpec.VolumeFlow.Warm
