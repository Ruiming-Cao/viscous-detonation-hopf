import Round2nFrozenLeft
import LeftArcCalibrated

noncomputable section
namespace HopfSpec.LeftFrame
open BurntTightInputs

def eigenShift (i : Fin 2) : ℚ := ![-6083237134845745/10^15,-1738023491283285/10^15] i
def eigenRow (i : Fin 2) : ProfilePoint →L[ℝ] ℝ :=
  (ContinuousLinearMap.proj i : CutoffPoint →L[ℝ] ℝ).comp frozenLeft
def eigenDefect (i : Fin 2) : ProfilePoint →L[ℝ] ℝ :=
  (eigenRow i).comp baseMatrix - (eigenShift i : ℝ) • eigenRow i

private def errorEntry (i : Fin 2) (j : Fin 4) : ℝ :=
  (∑ l : Fin 4, (frozenLeftCoeff i l : ℝ)*burntJacobian leftParam l j) -
    (eigenShift i : ℝ)*(frozenLeftCoeff i j : ℝ)
private def pointBox (q : ℚ) : QInterval := NonemptyInterval.pure q
private theorem point_ok (q : ℚ) : encloses (pointBox q) (q:ℝ) := ⟨le_rfl,le_rfl⟩
private def errorBox (i : Fin 2) (j : Fin 4) : QInterval :=
  let t := fun l => boxMul (pointBox (frozenLeftCoeff i l)) (jacBox rateBox l j)
  boxAdd (boxAdd (boxAdd (boxAdd (t 0) (t 1)) (t 2)) (t 3))
    (boxNeg (boxMul (pointBox (eigenShift i)) (pointBox (frozenLeftCoeff i j))))
private theorem entries (i : Fin 2) (j : Fin 4) : encloses (errorBox i j) (errorEntry i j) := by
  have h (l : Fin 4) := boxMul_sound (point_ok (frozenLeftCoeff i l))
    (jacobian_ok LeftArc.calibrated_rate_mem l j)
  simpa only [errorEntry,Fin.sum_univ_four,sub_eq_add_neg] using
    boxAdd_sound (boxAdd_sound (boxAdd_sound (boxAdd_sound (h 0) (h 1)) (h 2)) (h 3))
      (boxNeg_sound (boxMul_sound (point_ok (eigenShift i)) (point_ok (frozenLeftCoeff i j))))

private def cap (i : Fin 2) (j : Fin 4) : ℚ := (!![28,14,16,12;0,0,15,14] i j : ℚ)/10^16
def eigenBudget (i : Fin 2) : ℚ := ![7/10^15,29/10^16] i
private theorem edge (i : Fin 2) (j : Fin 4) :
    -(cap i j) ≤ (errorBox i j).fst ∧ (errorBox i j).snd ≤ cap i j := by
  fin_cases i <;> fin_cases j <;> decide +kernel
private theorem cap_sum (i : Fin 2) : (∑ j, cap i j) = eigenBudget i := by
  fin_cases i <;> decide +kernel
theorem eigenShift_lt (i : Fin 2) : eigenShift i < -1 := by fin_cases i <;> decide +kernel
private theorem row_dot (i : Fin 2) (x : ProfilePoint) :
    eigenRow i x=∑ j : Fin 4, (frozenLeftCoeff i j : ℝ)*x j := by
  rw [Fin.sum_univ_four]; rfl
private theorem defect_dot (i : Fin 2) (x : ProfilePoint) :
    eigenDefect i x=∑ j : Fin 4, errorEntry i j*x j := by
  change eigenRow i (baseMatrix x) - (eigenShift i:ℝ)*eigenRow i x = _
  rw [row_dot,row_dot,show baseMatrix x=(burntJacobian leftParam).mulVec x from burntJacobian_derivative _ _]
  simp only [errorEntry,Matrix.mulVec,dotProduct,Fin.sum_univ_four]
  ring

/-- Dual norm for the physical maximum norm, using the actual calibrated rate. -/
theorem frozen_eigen_defect (i : Fin 2) : ‖eigenDefect i‖ ≤ (eigenBudget i : ℝ) := by
  apply ContinuousLinearMap.opNorm_le_bound
  · fin_cases i <;> norm_num [eigenBudget]
  intro x
  rw [Real.norm_eq_abs,defect_dot]
  calc
    _ ≤ ∑ j : Fin 4, |errorEntry i j*x j| := Finset.abs_sum_le_sum_abs _ _
    _ ≤ ∑ j : Fin 4, (cap i j:ℝ)*‖x‖ := by
      apply Finset.sum_le_sum
      intro j _
      have ⟨lo,hi⟩ := entries i j
      have hl := (Rat.cast_le (K:=ℝ)).mpr (edge i j).1
      have hu := (Rat.cast_le (K:=ℝ)).mpr (edge i j).2
      rw [Rat.cast_neg] at hl
      rw [abs_mul]
      exact mul_le_mul (abs_le.mpr ⟨hl.trans lo,hi.trans hu⟩) (norm_le_pi_norm x j)
        (abs_nonneg _) (le_trans (abs_nonneg _) (abs_le.mpr ⟨hl.trans lo,hi.trans hu⟩))
    _ = _ := by rw [← Finset.sum_mul,← Rat.cast_sum,cap_sum]

#print axioms frozen_eigen_defect
end HopfSpec.LeftFrame
