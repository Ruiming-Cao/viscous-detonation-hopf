import QuadraticBudgetSound
import QuadraticTable

noncomputable section
open scoped BigOperators
namespace HopfSpec.QuadraticBudget
open FrozenMatching TransitionNodes QuadraticTable
open LeftArcNodes (dyadicNumerator dyadicMatrix)

def reference (s : Fin 324) (k : Fin 4) : ℝ :=
  let x := center s.castSucc
  dyadicMatrix.mulVec x k + B.mulVec (tensor x x) k - center s.succ k

def rationalReference (s : Fin 324) (k : Fin 4) : ℚ :=
  let x := raw s.castSucc
  (∑ j : Fin 4, ((dyadicNumerator k j:ℚ)/10^15)*x j) +
  (∑ j : Fin 16, bRat k j*(x ⟨j.val/4,by omega⟩*x ⟨j.val%4,by omega⟩)) -
  raw s.succ k

theorem reference_cast (s : Fin 324) (k : Fin 4) : reference s k = (rationalReference s k:ℝ) := by
  simp only [reference,rationalReference,center,Matrix.mulVec,dotProduct,dyadicMatrix,B,tensor,
    Rat.cast_add,Rat.cast_sub,Rat.cast_sum,Rat.cast_mul,Rat.cast_div,Rat.cast_intCast,Rat.cast_pow,Rat.cast_ofNat]

private def ok (i : Arc) : Prop :=
  raw (initial i) 2 ≤ 1000001*nodeWeight (entrance i) ∧
    ∀ k, |rationalReference (localArc i) k| ≤ (6/10^15)*raw (initial i) 2

private instance (i : Arc) : Decidable (ok i) := by unfold ok; infer_instance
set_option maxRecDepth 20000
set_option maxHeartbeats 0
private theorem all_ok (i : Arc) : ok i := by fin_cases i <;> decide +kernel

theorem center_size (i : Arc) : ‖center (initial i)‖ ≤ 1000001*w i := by
  rw [center_norm,w]
  simpa only [Rat.cast_mul,Rat.cast_ofNat] using (Rat.cast_le (K:=ℝ)).mpr (all_ok i).1

theorem reference_small (i : Arc) (k : Fin 4) :
    |reference (localArc i) k| ≤ (6/10^15)*‖center (initial i)‖ := by
  rw [reference_cast,center_norm]
  simpa only [Rat.cast_abs,Rat.cast_div,Rat.cast_mul,Rat.cast_pow,Rat.cast_ofNat] using
    (Rat.cast_le (K:=ℝ)).mpr ((all_ok i).2 k)

#print axioms center_size
#print axioms reference_small
end HopfSpec.QuadraticBudget
