import MatchingFrozenData
import HopfSpec.MatrixBounds

noncomputable section
namespace HopfSpec.MatchingTrialBlocks
open FrozenMatching LeftArcNodes

/-- Row-major input blocks from the frozen CSC rows (2+4s+k,4s+j). -/
def bits : Array Nat := packed_f64_rows "../work/round2e-trial-blocks.f64le" 352 16

def entry (s : Fin 352) (k j : Fin 4) : ℚ :=
  rationalWord ((bits[s.val]! >>> (64*(4*k.val+j.val))) % 2^64)

def block (s : Fin 352) : Matrix (Fin 4) (Fin 4) ℝ := fun k j => (entry s k j : ℝ)

private def approx : Matrix (Fin 4) (Fin 4) ℚ := fun k j => (dyadicNumerator k j : ℚ)/10^15
private def boxes (s : Fin 352) : Matrix (Fin 4) (Fin 4) QInterval :=
  fun k j => NonemptyInterval.pure (entry s k j)

set_option maxRecDepth 20000
set_option maxHeartbeats 20000000

private theorem rowChecks (s : Fin 352) : rowErrorCheck (boxes s) approx (71/10^13) = true := by
  have table : ∀ b : Fin 22, ∀ j : Fin 16,
      rowErrorCheck (boxes ⟨16*b.val+j.val,by omega⟩) approx (71/10^13) = true := by
    intro b; fin_cases b <;> decide +kernel
  simpa only [Nat.div_add_mod,Fin.eta] using table ⟨s.val/16,by omega⟩ ⟨s.val%16,by omega⟩

theorem block_error (s : Fin 352) (v : ProfilePoint) :
    ‖(block s).mulVec v-dyadicMatrix.mulVec v‖≤(71/10^13)*‖v‖ := by
  have ra : (fun k j => (approx k j : ℝ))=dyadicMatrix := by
    funext k j
    simp [approx,dyadicMatrix]
  have h k := rowErrorCheck_sound (rowChecks s)
    (show ∀ k j, encloses (boxes s k j) (block s k j) from fun _ _ => ⟨le_rfl,le_rfl⟩)
    v (norm_nonneg v) (fun j => norm_le_pi_norm v j) k
  apply (pi_norm_le_iff_of_nonneg (by positivity)).2
  intro k
  simpa only [Pi.sub_apply,Real.norm_eq_abs,ra,Rat.cast_div,Rat.cast_ofNat,Rat.cast_pow] using h k

/-- Flipping the input-block sign fails already at the first diagonal entry. -/
theorem reversed_sign_first_entry :
    29 < |-(block 0 0 0)-dyadicMatrix 0 0| := by
  have q : (29:ℚ) < |-entry 0 0 0-approx 0 0| := by decide +kernel
  have r := (Rat.cast_lt (K:=ℝ)).mpr q
  simpa only [approx,block,dyadicMatrix,Rat.cast_ofNat,Rat.cast_abs,Rat.cast_sub,Rat.cast_neg,
    Rat.cast_div,Rat.cast_intCast,Rat.cast_pow] using r

#print axioms block_error
#print axioms reversed_sign_first_entry
end HopfSpec.MatchingTrialBlocks
