import QuadraticTable
import LeftArcCalibrated

noncomputable section
open scoped BigOperators
namespace HopfSpec.QuadraticTable
open LeftArc BurntQuarterTable

def jRat (i j : Fin 4) : ℚ := (jInt i j:ℚ)/10^15
def jReal : Matrix (Fin 4) (Fin 4) ℝ := fun i j => (jRat i j:ℝ)
def qRat (r i j : Fin 4) : ℚ := (qInt r (flat i j):ℚ)/10^15
def qApprox : QuadCoef := fun r i j => (qRat r i j:ℝ)
private def hRat (r i j : Fin 4) : ℚ :=
  (∑ l, (pRat r l j*jRat l i + pRat r i l*jRat l j - jRat r l*pRat l i j))-qRat r i j

theorem linear_fraction_error (x : ProfilePoint) :
    ‖baseMatrix x-jReal.mulVec x‖ ≤ (1/10^12)*‖x‖ := by
  have chk : rowErrorCheck coarseJac jRat (1/10^12) = true := by decide +kernel
  have cert i j := containedCheck_sound (coarseCheck i j) (BurntTightInputs.jacobian_ok calibrated_rate_mem i j)
  apply (pi_norm_le_iff_of_nonneg (by positivity)).2
  intro i
  change |baseMatrix x i-jReal.mulVec x i| ≤ _
  rw [show baseMatrix x=(burntJacobian leftParam).mulVec x from burntJacobian_derivative _ _]
  simpa only [jReal,Rat.cast_div,Rat.cast_one,Rat.cast_pow,Rat.cast_ofNat] using
    rowErrorCheck_sound chk cert x (norm_nonneg _) (norm_le_pi_norm x) i

set_option maxHeartbeats 3000000
set_option maxRecDepth 6000
theorem rational_homological (z : ProfilePoint) :
    ‖P (jReal.mulVec z) z+P z (jReal.mulVec z)-jReal.mulVec (P z z)-bil qApprox z z‖ ≤
      (1/10^11)*‖z‖^2 := by
  have chk : ∀ r, (∑ i,∑ j, |hRat r i j|) ≤ (1:ℚ)/10^11 := by decide +kernel
  let h : QuadCoef := fun r i j => (hRat r i j:ℝ)
  have hb r : (∑ i,∑ j, |h r i j|) ≤ (1:ℝ)/10^11 := by
    simpa only [h,Rat.cast_sum,Rat.cast_abs,Rat.cast_div,Rat.cast_one,Rat.cast_pow,Rat.cast_ofNat] using
      (Rat.cast_le (K:=ℝ)).mpr (chk r)
  have eqn : P (jReal.mulVec z) z+P z (jReal.mulVec z)-jReal.mulVec (P z z)-bil qApprox z z=bil h z z := by
    funext r
    simp only [P,pCoef,qApprox,bil,h,hRat,jReal,Pi.sub_apply,Pi.add_apply,Matrix.mulVec,dotProduct,
      Rat.cast_sub,Rat.cast_sum,Rat.cast_add,Rat.cast_mul,Fin.sum_univ_four]
    ring
  rw [eqn]
  exact (bil_bound (by norm_num) hb z z).trans_eq (by ring)

#print axioms linear_fraction_error
#print axioms rational_homological
end HopfSpec.QuadraticTable
