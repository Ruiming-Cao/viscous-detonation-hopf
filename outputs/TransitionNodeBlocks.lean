import TransitionNodes
import HopfSpec.MatrixBounds

noncomputable section
namespace HopfSpec.TransitionNodes
open LeftArcNodes

private def approx : Matrix (Fin 4) (Fin 4) ℚ := fun i j => (dyadicNumerator i j : ℚ)/10^15
private def boxes (s : Fin 324) : Matrix (Fin 4) (Fin 4) QInterval :=
  fun i j => NonemptyInterval.pure (rawBlock s i j)
private def margin (s : Fin 324) (C : ℚ) := C*raw s.castSucc 2 + 8/10^12

set_option maxRecDepth 30000
set_option maxHeartbeats 20000000

private theorem block_cert {s : Fin 324} {C : ℚ}
    (check : rowErrorCheck (boxes s) approx (margin s C)=true) (v : ProfilePoint) :
    ‖(block s).mulVec v-dyadicMatrix.mulVec v‖ ≤
      ((C:ℝ)*‖center s.castSucc‖+8/10^12)*‖v‖ := by
  have ra : (fun i j => (approx i j:ℝ))=dyadicMatrix := by
    funext i j; simp [approx,dyadicMatrix]
  have hh i := rowErrorCheck_sound check
    (show ∀ i j, encloses (boxes s i j) (block s i j) from fun _ _ => ⟨le_rfl,le_rfl⟩)
    v (norm_nonneg v) (fun j => norm_le_pi_norm v j) i
  have nonneg : (0:ℝ)≤(margin s C:ℝ) := by
    exact_mod_cast (of_decide_eq_true check).1
  have h : ‖(block s).mulVec v-dyadicMatrix.mulVec v‖ ≤ (margin s C:ℝ)*‖v‖ := by
    apply (pi_norm_le_iff_of_nonneg (mul_nonneg nonneg (norm_nonneg _))).2
    intro i
    simpa only [Pi.sub_apply,Real.norm_eq_abs,ra] using hh i
  simpa [margin,center_norm] using h

private theorem global_checks : ∀ s : Fin 324, rowErrorCheck (boxes s) approx (margin s 62)=true := by
  intro s
  have h : ∀ b : Fin 18, ∀ j : Fin 18,
      let i : Fin 324 := ⟨18*b.val+j.val,by omega⟩
      rowErrorCheck (boxes i) approx (margin i 62)=true := by
    intro b; fin_cases b <;> decide +kernel
  simpa only [Nat.div_add_mod,Fin.eta] using h ⟨s.val/18,by omega⟩ ⟨s.val%18,by omega⟩

private theorem prefix_checks : ∀ s : Fin 207, let i : Fin 324 := ⟨s.val,by omega⟩
    rowErrorCheck (boxes i) approx (margin i 46)=true := by decide +kernel

theorem block_error (s : Fin 324) (v : ProfilePoint) :
    ‖(block s).mulVec v-dyadicMatrix.mulVec v‖ ≤
      (62*‖center s.castSucc‖+8/10^12)*‖v‖ := by
  simpa only [Rat.cast_ofNat] using block_cert (global_checks s) v

theorem block_error_prefix (s : Fin 324) (hs : s.val<207) (v : ProfilePoint) :
    ‖(block s).mulVec v-dyadicMatrix.mulVec v‖ ≤
      (46*‖center s.castSucc‖+8/10^12)*‖v‖ := by
  simpa only [Rat.cast_ofNat] using block_cert (prefix_checks ⟨s.val,hs⟩) v

#print axioms block_error
#print axioms block_error_prefix
end HopfSpec.TransitionNodes
