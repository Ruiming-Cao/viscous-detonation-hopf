import Round2oPerron
import Round2nFrozenLeft
import LeftArcCalibrated

noncomputable section
namespace HopfSpec.LeftFrame

def stableTest (i : Fin 2) : ProfilePoint →L[ℝ] ℝ :=
  (ContinuousLinearMap.proj i : CutoffPoint →L[ℝ] ℝ).comp frozenLeft

def stableSigma : Fin 2 → ℚ := ![-6083237134845745/10^15,-1738023491283285/10^15]
def defectCap : Fin 2 → ℚ := ![684/10^17,279/10^17]
def testCap : Fin 2 → ℚ := ![18/10,13/10]

private def eBox (i : Fin 2) (k : Fin 4) : QInterval :=
  boxAdd (sumBox (fun j : Fin 4 => boxMul (NonemptyInterval.pure (frozenLeftCoeff i j))
    (BurntTightInputs.jacBox BurntTightInputs.rateBox j k)))
    (NonemptyInterval.pure (-(stableSigma i*frozenLeftCoeff i k)))

private def eEntry (i : Fin 2) (k : Fin 4) : ℝ :=
  (∑ j, (frozenLeftCoeff i j:ℝ)*(burntJacobian leftParam j k)) -
    (stableSigma i:ℝ)*(frozenLeftCoeff i k:ℝ)

private theorem pure_mem (q : ℚ) : encloses (NonemptyInterval.pure q) (q:ℝ) := ⟨le_rfl,le_rfl⟩

private theorem entry_mem (i : Fin 2) (k : Fin 4) : encloses (eBox i k) (eEntry i k) := by
  have z := boxAdd_sound (sumBox_sound _ _ (fun j =>
    boxMul_sound (pure_mem (frozenLeftCoeff i j))
      (BurntTightInputs.jacobian_ok LeftArc.calibrated_rate_mem j k)))
    (pure_mem (-(stableSigma i*frozenLeftCoeff i k)))
  simpa only [eBox,eEntry,Rat.cast_neg,Rat.cast_mul,sub_eq_add_neg] using z

private def zeroRow : Matrix (Fin 1) (Fin 4) ℚ := fun _ _ => 0

private theorem checked (i : Fin 2) : rowErrorCheck (fun (_ : Fin 1) k => eBox i k)
    zeroRow (defectCap i) = true := by fin_cases i <;> decide +kernel

private theorem test_apply (i : Fin 2) (x : ProfilePoint) :
    stableTest i x = ∑ j, (frozenLeftCoeff i j:ℝ)*x j := by
  simp only [Fin.sum_univ_four]
  rfl

theorem stableTest_defect (i : Fin 2) :
    ‖(stableTest i).comp baseMatrix - (stableSigma i:ℝ) • stableTest i‖ ≤ (defectCap i:ℝ) := by
  have pos : 0 ≤ (defectCap i:ℝ) := by fin_cases i <;> norm_num [defectCap]
  apply ContinuousLinearMap.opNorm_le_bound _ pos
  intro x
  have h := rowErrorCheck_sound (checked i) (fun _ k => entry_mem i k) x (norm_nonneg _) (norm_le_pi_norm x) 0
  change |stableTest i (baseMatrix x)-(stableSigma i:ℝ)*stableTest i x| ≤ _
  calc
    _ = |∑ k, eEntry i k*x k| := by
      rw [test_apply,test_apply,show baseMatrix x=(burntJacobian leftParam).mulVec x from burntJacobian_derivative _ _]
      simp only [eEntry, Matrix.mulVec,dotProduct,Fin.sum_univ_four]
      ring_nf
    _ ≤ _ := by simpa only [Matrix.mulVec,dotProduct,zeroRow,Rat.cast_zero,zero_mul,
      Finset.sum_const_zero,sub_zero] using h

theorem stableTest_norm (i : Fin 2) : ‖stableTest i‖ ≤ (testCap i:ℝ) := by
  have h : (∑ j, |frozenLeftCoeff i j|) ≤ testCap i := by fin_cases i <;> decide +kernel
  have hr : (∑ j, |(frozenLeftCoeff i j:ℝ)|) ≤ (testCap i:ℝ) := by exact_mod_cast h
  apply ContinuousLinearMap.opNorm_le_bound _
    ((Finset.sum_nonneg (fun j _ => abs_nonneg ((frozenLeftCoeff i j):ℝ))).trans hr)
  intro x
  rw [Real.norm_eq_abs,test_apply]
  calc
    _ ≤ ∑ j, |(frozenLeftCoeff i j:ℝ)*x j| := Finset.abs_sum_le_sum_abs _ _
    _ ≤ ∑ j, |(frozenLeftCoeff i j:ℝ)| * ‖x‖ := Finset.sum_le_sum fun j _ => by
      rw [abs_mul]; exact mul_le_mul_of_nonneg_left (norm_le_pi_norm x j) (abs_nonneg _)
    _ ≤ _ := by rw [←Finset.sum_mul]; exact mul_le_mul_of_nonneg_right hr (norm_nonneg x)

#print axioms stableTest_defect
#print axioms stableTest_norm
end HopfSpec.LeftFrame
