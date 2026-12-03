import LeftArcNodes

noncomputable section
open private pair den in HopfSpec.LeftArcNodes.corrected
namespace HopfSpec.LeftArcNodes

def directionalNumerator : Matrix (Fin 4) (Fin 4) ℤ :=
  !![100083,-40000,0,0; -38733,-51204,-31747,-31747; 0,0,0,13109; 0,0,5662,-13109]

def directionalMatrix : Matrix (Fin 4) (Fin 4) ℝ :=
  fun i j => (directionalNumerator i j : ℝ)/10000

private def dotInt (m : Matrix (Fin 4) (Fin 4) ℤ) (x : Fin 4 → ℤ) (k : Fin 4) : ℤ :=
  m k 0*x 0 + m k 1*x 1 + m k 2*x 2 + m k 3*x 3

private def checkedDirections (n : ℕ) : Prop :=
  let x := (pair n).2
  let z := dotInt directionalNumerator x
  ∀ k : Fin 4, |z k| ≤ 4300*|x 2| ∧
    |dotInt directionalNumerator z k| ≤ 19000000*|x 2|

private instance (n : ℕ) : Decidable (checkedDirections n) := by
  unfold checkedDirections; infer_instance

set_option maxRecDepth 20000
set_option maxHeartbeats 6000000

private theorem direction_blocks : ∀ b : Fin 22, ∀ j : Fin 16,
    checkedDirections (16*b.val+j.val) := by
  intro b; fin_cases b <;> decide +kernel

private theorem mat_row (x : Fin 4 → ℤ) (d : ℝ) (hd : d ≠ 0) (k : Fin 4) :
    directionalMatrix.mulVec (fun j => (x j : ℝ)/d) k =
      (dotInt directionalNumerator x k : ℝ)/(10000*d) := by
  simp only [Matrix.mulVec, dotProduct, Fin.sum_univ_four, directionalMatrix, dotInt,
    Int.cast_add, Int.cast_mul]
  field_simp

/-- Relative directional bounds for the rounded burnt Jacobian at every arc entrance. -/
theorem all_center_directions (i : Fin 352) :
    let x := corrected i.castSucc
    ‖directionalMatrix.mulVec x‖ ≤ 43/100*‖x‖ ∧
    ‖directionalMatrix.mulVec (directionalMatrix.mulVec x)‖ ≤ 19/100*‖x‖ := by
  dsimp only
  have pos : 0 < (den:ℝ) := by norm_num [den]
  have pos2 : 0 < 10000*(den:ℝ) := by positivity
  have pos3 : 0 < 10000*(10000*(den:ℝ)) := by positivity
  let x := (pair i.val).2
  let z := dotInt directionalNumerator x
  have h : checkedDirections i.val := by
    have eqn : 16*(i.val/16)+i.val%16=i.val := Nat.div_add_mod i.val 16
    rw [←eqn]; exact direction_blocks ⟨i.val/16,by omega⟩ ⟨i.val%16,by omega⟩
  have r1 : directionalMatrix.mulVec (corrected i.castSucc) = fun k => (z k : ℝ)/(10000*den) := by
    funext k; exact mat_row x den pos.ne' k
  have r2 (k : Fin 4) : directionalMatrix.mulVec (directionalMatrix.mulVec (corrected i.castSucc)) k =
      (dotInt directionalNumerator z k : ℝ)/(10000*(10000*den)) := by
    rw [r1]; exact mat_row z _ pos2.ne' k
  have rel : |(x 2 : ℝ)| ≤ (den:ℝ)*‖corrected i.castSucc‖ := by
    have v := norm_le_pi_norm (corrected i.castSucc) 2
    change |(x 2 : ℝ)/(den:ℝ)| ≤ _ at v
    rw [abs_div, abs_of_pos pos, div_le_iff₀ pos] at v
    simpa only [mul_comm] using v
  constructor
  · apply (pi_norm_le_iff_of_nonneg (by positivity)).2
    intro k
    change |directionalMatrix.mulVec (corrected i.castSucc) k| ≤ _
    rw [r1,abs_div,abs_of_pos pos2,div_le_iff₀ pos2]
    have b : |(z k : ℝ)| ≤ 4300*|(x 2 : ℝ)| := by exact_mod_cast (h k).1
    linarith only [b, mul_le_mul_of_nonneg_left rel (by norm_num : (0:ℝ)≤4300)]
  · apply (pi_norm_le_iff_of_nonneg (by positivity)).2
    intro k
    change |directionalMatrix.mulVec (directionalMatrix.mulVec (corrected i.castSucc)) k| ≤ _
    rw [r2,abs_div,abs_of_pos pos3,div_le_iff₀ pos3]
    have b : |(dotInt directionalNumerator z k : ℝ)| ≤ 19000000*|(x 2 : ℝ)| := by
      exact_mod_cast (h k).2
    linarith only [b,mul_le_mul_of_nonneg_left rel (by norm_num : (0:ℝ)≤19000000)]

#print axioms all_center_directions
end HopfSpec.LeftArcNodes
