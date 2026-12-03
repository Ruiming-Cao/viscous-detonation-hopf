import QuadraticPropagatorArithmetic
import QuadraticTensor

noncomputable section
open scoped BigOperators
namespace HopfSpec.QuadraticTable
open QuadraticField

private theorem q_fraction_error (z : ProfilePoint) :
    ‖Q z z-bil qApprox z z‖ ≤ (16/10^13)*‖z‖^2 := by
  let p : QuadCoef := fun r i j => qCoeff r i j-qApprox r i j
  have chk : ∀ r i j, qRat r i j = qCoeffApprox r i j := by decide +kernel
  have h r i j : |p r i j| ≤ 1/10^13 := by simpa only [p,qApprox,chk] using qCoeff_error r i j
  have hr r : (∑ i, ∑ j, |p r i j|) ≤ 16/10^13 := by
    calc _ ≤ ∑ _i : Fin 4, ∑ _j : Fin 4, (1/10^13:ℝ) :=
           Finset.sum_le_sum fun i _ => Finset.sum_le_sum fun j _ => h r i j
         _ = _ := by norm_num
  have eqn : Q z z-bil qApprox z z = bil p z z := by
    funext r
    simp only [bil,p,Pi.sub_apply,Q_eq_sum,sub_mul,Finset.sum_sub_distrib]
  rw [eqn]
  exact (bil_bound (by norm_num) hr z z).trans_eq (by ring)

/-- Defect of the bilinear normal form for the physical, calibrated field. -/
theorem homological (z : ProfilePoint) :
    ‖P (baseMatrix z) z+P z (baseMatrix z)-baseMatrix (P z z)-Q z z‖ ≤ (1/10^9)*‖z‖^2 := by
  let d := baseMatrix z-jReal.mulVec z
  let a := P d z
  let b := P z d
  let c := baseMatrix (P z z)-jReal.mulVec (P z z)
  let e := Q z z-bil qApprox z z
  let s := P (jReal.mulVec z) z+P z (jReal.mulVec z)-jReal.mulVec (P z z)-bil qApprox z z
  have eqn : P (baseMatrix z) z+P z (baseMatrix z)-baseMatrix (P z z)-Q z z=a+b-c-e+s := by
    dsimp only [a,b,c,d,e,s,P]
    rw [bil_sub_left,bil_sub_right]
    abel
  have hd : ‖d‖ ≤ (1/10^12)*‖z‖ := linear_fraction_error z
  have ha : ‖a‖ ≤ (53/10^12)*‖z‖^2 := calc
    _ ≤ 53*‖d‖*‖z‖ := P_bound _ _
    _ ≤ 53*((1/10^12)*‖z‖)*‖z‖ := by gcongr
    _ = _ := by ring
  have hb : ‖b‖ ≤ (53/10^12)*‖z‖^2 := calc
    _ ≤ 53*‖z‖*‖d‖ := P_bound _ _
    _ ≤ 53*‖z‖*((1/10^12)*‖z‖) := by gcongr
    _ = _ := by ring
  have hc : ‖c‖ ≤ (53/10^12)*‖z‖^2 := calc
    _ ≤ (1/10^12)*‖P z z‖ := linear_fraction_error _
    _ ≤ (1/10^12)*(53*‖z‖*‖z‖) := mul_le_mul_of_nonneg_left (P_bound z z) (by norm_num)
    _ = _ := by ring
  have he : ‖e‖ ≤ _ := q_fraction_error z
  have hs : ‖s‖ ≤ _ := rational_homological z
  rw [eqn]
  linarith only [norm_add_le a b,norm_sub_le (a+b) c,norm_sub_le (a+b-c) e,
    norm_add_le (a+b-c-e) s,ha,hb,hc,he,hs,sq_nonneg ‖z‖]

#print axioms homological
end HopfSpec.QuadraticTable
