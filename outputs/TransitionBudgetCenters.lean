import TransitionBudgetSound
import TransitionNodes

noncomputable section
open scoped BigOperators
namespace HopfSpec.TransitionBudget
open TransitionNodes FrozenMatching
open LeftArcNodes (dyadicNumerator dyadicMatrix)

def base {n : ℕ} (h : n≤324) (i : Fin n) : Fin 325 := ⟨i.val,by have := i.isLt; omega⟩
def next {n : ℕ} (h : n≤324) (i : Fin n) : Fin 325 := ⟨i.val+1,by have := i.isLt; omega⟩

private def qJump (i : Fin 64) (k : Fin 4) : ℚ :=
  let x := raw (base (by decide) i)
  let a := dyadicNumerator k
  ((a 0:ℚ)*x 0 + (a 1:ℚ)*x 1 + (a 2:ℚ)*x 2 + (a 3:ℚ)*x 3)/(10:ℚ)^15 -
    raw (next (by decide) i) k

private def valid (i : Fin 64) : Prop :=
  ∀ k : Fin 4, |raw (base (by decide) i) k| ≤ 1000001 * nodeWeight (entrance (by decide) i) ∧
    |qJump i k| ≤ 2*|raw (base (by decide) i) 2|^2
private instance (i : Fin 64) : Decidable (valid i) := by unfold valid; infer_instance

set_option maxRecDepth 30000
set_option maxHeartbeats 0
private theorem valid_rows (i : Fin 64) : valid i := by fin_cases i <;> decide +kernel

theorem center_size_jump {n : ℕ} (hn : n≤64) (i : Fin n) :
    let h : n≤324 := by omega
    let x := center (base h i)
    let y := center (next h i)
    ‖x‖ ≤ 1000001*(nodeWeight (entrance h i):ℝ) ∧
      ∀ k, |dyadicMatrix.mulVec x k - y k| ≤ 2*‖x‖^2 := by
  dsimp only
  let j : Fin 64 := ⟨i.val,by have := i.isLt; omega⟩
  have chk := valid_rows j
  constructor
  · apply (pi_norm_le_iff_of_nonneg (by exact mul_nonneg (by norm_num) (by exact_mod_cast
      (nodeWeight_pos (entrance (by omega : n≤324) i)).le))).2
    intro k
    change |(raw (base (by decide) j) k : ℝ)| ≤ 1000001*(nodeWeight (entrance (by decide) j):ℝ)
    exact_mod_cast (chk k).1
  · intro k
    have row : dyadicMatrix.mulVec (center (base (by decide) j)) k - center (next (by decide) j) k =
        (qJump j k : ℝ) := by
      simp only [qJump,dyadicMatrix,Matrix.mulVec,dotProduct,Fin.sum_univ_four,center,
        Rat.cast_add,Rat.cast_sub,Rat.cast_div,Rat.cast_mul,Rat.cast_intCast,Rat.cast_pow,Rat.cast_ofNat]
      ring
    change |dyadicMatrix.mulVec (center (base (by decide) j)) k - center (next (by decide) j) k| ≤ _
    rw [row]
    have cert : |(qJump j k : ℝ)| ≤ 2*|(raw (base (by decide) j) 2:ℝ)|^2 := by exact_mod_cast (chk k).2
    have coord := norm_le_pi_norm (center (base (by decide) j)) 2
    apply cert.trans
    exact mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (abs_nonneg _) coord 2) (by norm_num)

#print axioms center_size_jump
end HopfSpec.TransitionBudget


