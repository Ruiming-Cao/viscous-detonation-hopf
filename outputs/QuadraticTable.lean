import QuadraticLift
import QuadraticTableData

noncomputable section
open scoped BigOperators
namespace HopfSpec.QuadraticTable
open LeftArcNodes

def pRat (r i j : Fin 4) : ℚ := (pInt r (flat i j):ℚ)/10^14
def pCoef (r i j : Fin 4) : ℝ := (pRat r i j:ℝ)
def P : ProfilePoint → ProfilePoint → ProfilePoint := bil pCoef
def bRat (r : Fin 4) (k : Fin 16) : ℚ := (bInt r k:ℚ)/10^44
def B : Matrix (Fin 4) (Fin 16) ℝ := fun r k => (bRat r k:ℝ)
theorem B_eq_ratCast (r : Fin 4) (k : Fin 16) : B r k = (bRat r k:ℝ) := rfl

theorem P_bound (x y : ProfilePoint) : ‖P x y‖≤53*‖x‖*‖y‖ := by
  apply bil_bound (by norm_num)
  have cert : ∀ r, (∑ i, ∑ j, |pRat r i j|) ≤ 53 := by decide +kernel
  intro r
  simpa only [pCoef,Rat.cast_sum,Rat.cast_abs,Rat.cast_ofNat] using (Rat.cast_le (K:=ℝ)).mpr (cert r)

theorem P_diff (x y : ProfilePoint) : ‖P x x-P y y‖≤53*(‖x‖+‖y‖)*‖x-y‖ := by
  have eqn : P x x-P y y=P (x-y) x+P y (x-y) := by
    unfold P
    rw [bil_sub_left,bil_sub_right]; abel
  rw [eqn]
  exact (norm_add_le _ _).trans ((add_le_add (P_bound _ _) (P_bound _ _)).trans_eq (by ring))

theorem P_deriv {z : ℝ → ProfilePoint} {dz : ProfilePoint} {S : Set ℝ} {t : ℝ}
    (hz : HasDerivWithinAt z dz S t) :
    HasDerivWithinAt (fun s => P (z s) (z s)) (P dz (z t)+P (z t) dz) S t := bil_deriv pCoef hz

private def mq (i j : Fin 4) : ℚ := (dyadicNumerator i j : ℚ)/10^15
private theorem mcast (i j : Fin 4) : (mq i j:ℝ)=dyadicMatrix i j := by
  simp [mq,dyadicMatrix]

private theorem bcert : ∀ r i j, bRat r (flat i j) =
    (∑ a, ∑ b, pRat r a b*mq a i*mq b j) - ∑ a, mq r a*pRat a i j := by decide +kernel

private theorem bcoef (r i j : Fin 4) : B r (flat i j) =
    (∑ a, ∑ b, pCoef r a b*dyadicMatrix a i*dyadicMatrix b j) - ∑ a, dyadicMatrix r a*pCoef a i j := by
  simpa only [B,pCoef,Rat.cast_sub,Rat.cast_sum,Rat.cast_mul,mcast] using
    congrArg (fun q : ℚ => (q:ℝ)) (bcert r i j)

theorem tensor_apply (A : Matrix (Fin 4) (Fin 16) ℝ) (x y : ProfilePoint) :
    A.mulVec (tensor x y)=bil (fun r i j => A r (flat i j)) x y := by
  funext r
  let e : Fin 4 × Fin 4 ≃ Fin 16 := finProdFinEquiv
  have he (i j : Fin 4) : e (i,j) = flat i j := Fin.ext (Nat.add_comm _ _)
  have ht (i j : Fin 4) : tensor x y (flat i j) = x i*y j := by
    unfold tensor
    congr 2 <;> apply Fin.ext <;> simp only [flat] <;> have := j.isLt <;> omega
  change (∑ k, A r k*tensor x y k) = _
  rw [←e.sum_comp (fun k => A r k*tensor x y k),Fintype.sum_prod_type]
  simp only [he,ht,bil,mul_assoc]

set_option maxRecDepth 6000
set_option maxHeartbeats 4000000
theorem B_apply (x : ProfilePoint) :
    B.mulVec (tensor x x) = P (dyadicMatrix.mulVec x) (dyadicMatrix.mulVec x)-dyadicMatrix.mulVec (P x x) := by
  rw [tensor_apply]
  funext r
  simp only [P,bil,Pi.sub_apply,Matrix.mulVec,dotProduct,bcoef,Fin.sum_univ_four]
  ring

#print axioms P_bound
#print axioms P_diff
#print axioms P_deriv
#print axioms B_apply
end HopfSpec.QuadraticTable
