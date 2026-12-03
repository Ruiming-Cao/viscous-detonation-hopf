import BurntQuarterTable
import LeftQuarterPolynomialMatrix
import LeftArcDyadicJump

noncomputable section
namespace HopfSpec.BurntQuarterMatrix
open BurntQuarterTable LeftArc LeftArcNodes BurntTightInputs

private theorem enclosedTerm (hr : encloses rateBox (rate leftParam)) :
    ∀ n, n ≤ 40 → ∀ i j, encloses (term n i j) (quarterTerm n i j) := by
  intro n
  induction n with
  | zero =>
    intro _ i j
    apply containedCheck_sound (initialCheck i j)
    by_cases h : i=j <;> simp [quarterTerm,Matrix.one_apply,h,encloses,NonemptyInterval.pure]
  | succ n ih =>
    intro hn i j
    have hJ a b := containedCheck_sound (coarseCheck a b) (jacobian_ok hr a b)
    have hp := sumBox_sound _ _ (fun k => boxMul_sound (hJ i k) (ih (by omega) k j))
    let c : ℚ := (4*((n:ℚ)+1))⁻¹
    have hc : encloses (NonemptyInterval.pure c) (c:ℝ) := ⟨le_rfl,le_rfl⟩
    apply containedCheck_sound ((of_decide_eq_true (steps ⟨n,by omega⟩)) i j)
    simpa only [stepBox,productBox,c,quarterTerm,Matrix.smul_apply,smul_eq_mul,
      Matrix.mul_apply,Rat.cast_inv,Rat.cast_mul,Rat.cast_ofNat,Rat.cast_add,
      Rat.cast_natCast,Rat.cast_one] using boxMul_sound hc hp

private theorem enclosedSum (hr : encloses rateBox (rate leftParam)) :
    ∀ n, n ≤ 40 → ∀ i j, encloses (accum n i j) (quarterSum n i j) := by
  intro n
  induction n with
  | zero => exact fun _ => enclosedTerm hr 0 (by decide)
  | succ n ih =>
    intro hn i j
    exact boxAdd_sound (ih (by omega) i j) (enclosedTerm hr (n+1) hn i j)

private def Mq : Matrix (Fin 4) (Fin 4) ℚ := fun i j => (dyadicNumerator i j : ℚ)/10^15

set_option maxRecDepth 30000
set_option maxHeartbeats 16000000
private theorem rowCheck : rowErrorCheck (accum 40) Mq (5639/10^16) = true := by
  decide +kernel

/-- The rational Taylor table discharges the concrete propagator hypothesis
    once the model's calibration integral lies in the verified target box. -/
theorem matrix_error_of_rate (hr : encloses rateBox (rate leftParam))
    {L : ℝ → StateOperator} (l0 : L 0=ContinuousLinearMap.id ℝ ProfilePoint)
    (leq : ∀ h, solvesOn (fun _ => baseMatrix) (fun s => L s h) 0 1)
    (v : ProfilePoint) :
    ‖L (1/4) v-dyadicMatrix.mulVec v‖ ≤ (564/10^15)*‖v‖ := by
  have ratM : (fun i j => (Mq i j : ℝ)) = dyadicMatrix := by
    funext i j
    simp [Mq,dyadicMatrix]
  have hrow i := rowErrorCheck_sound rowCheck (enclosedSum hr 40 (by decide))
    v (norm_nonneg v) (fun j => norm_le_pi_norm v j) i
  have poly : ‖baseTaylor 40 (1/4) v-dyadicMatrix.mulVec v‖ ≤ (5639/10^16)*‖v‖ := by
    apply (pi_norm_le_iff_of_nonneg (by positivity)).2
    intro i
    rw [←quarterSum_apply] 
    simpa only [Pi.sub_apply, Real.norm_eq_abs,ratM,Rat.cast_div,Rat.cast_ofNat,
      Rat.cast_pow] using hrow i
  have tr := ((L (1/4)-baseTaylor 40 (1/4)).le_opNorm v).trans
    (mul_le_mul_of_nonneg_right (quarter_taylor_error l0 leq) (norm_nonneg v))
  have e := norm_sub_le_norm_sub_add_norm_sub (L (1/4) v)
    (baseTaylor 40 (1/4) v) (dyadicMatrix.mulVec v)
  change ‖L (1/4) v-baseTaylor 40 (1/4) v‖≤_ at tr
  linarith only [e,tr,poly,norm_nonneg v]

#print axioms matrix_error_of_rate
end HopfSpec.BurntQuarterMatrix
