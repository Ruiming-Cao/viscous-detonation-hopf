import LeftArcNodes

noncomputable section
open private pair den in HopfSpec.LeftArcNodes.corrected
namespace HopfSpec.LeftArcNodes

def dyadicNumerator : Matrix (Fin 4) (Fin 4) ℤ :=
  !![14665821236384466,-3591264999032562,923417511087888,892700283084161;
    -3477501338975382,1082962270582740,-666161283215074,-626718548565296;
     0,0,1020935973778708,281607594538125;
     0,0,121632645197878,739328379240583]

def dyadicMatrix : Matrix (Fin 4) (Fin 4) ℝ :=
  fun k j => (dyadicNumerator k j : ℝ)/10^15

private def numeratorJump (i : ℕ) (k : Fin 4) : ℤ :=
  let a := (pair i).2
  let m := dyadicNumerator k
  m 0*a 0+m 1*a 1+m 2*a 2+m 3*a 3-10^15*(pair (i+1)).2 k

private def checkedJump (i : ℕ) (u v : ℕ) : Prop :=
  ∀ k : Fin 4, |numeratorJump i k| * v ≤ u*(10^15*den)

private instance (i u v : ℕ) : Decidable (checkedJump i u v) := by
  unfold checkedJump; infer_instance

set_option maxRecDepth 20000
set_option maxHeartbeats 6000000

private theorem dyadic_bound {i : Fin 352} {u v : ℕ} (hv : 0<v)
    (h : checkedJump i.val u v) :
    ‖dyadicMatrix.mulVec (corrected i.castSucc)-corrected i.succ‖≤(u:ℝ)/v := by
  have D : 0<(den:ℝ) := by norm_num [den]
  have vpos : 0<(v:ℝ) := by exact_mod_cast hv
  apply (pi_norm_le_iff_of_nonneg (div_nonneg (Nat.cast_nonneg _) vpos.le)).2
  intro k
  have row :
      dyadicMatrix.mulVec (corrected i.castSucc) k-corrected i.succ k =
      (numeratorJump i.val k : ℝ)/(10^15*den) := by
    simp only [Matrix.mulVec,dotProduct,Fin.sum_univ_four,dyadicMatrix,corrected,numeratorJump,
      Fin.coe_castSucc,Fin.val_succ,Int.cast_sub,Int.cast_mul,Int.cast_add,Int.cast_pow,Int.cast_ofNat]
    field_simp [D.ne']; ring
  change |dyadicMatrix.mulVec (corrected i.castSucc) k-corrected i.succ k|≤_
  rw [row,abs_div,abs_of_pos (by positivity : (0:ℝ)<10^15*den),
    div_le_div_iff₀ (by positivity : (0:ℝ)<10^15*den) vpos]
  exact_mod_cast h k

theorem first_corrected_size : ‖corrected 0‖≤9/10^30 := by
  have D : 0<(den:ℝ) := by norm_num [den]
  have entries : ∀ k : Fin 4, |(pair 0).2 k| * 10^30≤9*den := by decide +kernel
  apply (pi_norm_le_iff_of_nonneg (by norm_num : (0:ℝ)≤9/10^30)).2
  intro k
  change |((pair 0).2 k : ℝ)/den|≤_
  rw [abs_div,abs_of_pos D,div_le_div_iff₀ D (by norm_num : (0:ℝ)<10^30)]
  exact_mod_cast entries k

theorem first_dyadic_jump :
    ‖dyadicMatrix.mulVec (corrected 0)-corrected 1‖≤12/10^45 := by
  have hh := dyadic_bound (i:=0) (u:=12) (v:=10^45) (by decide) (by decide +kernel)
  change ‖dyadicMatrix.mulVec (corrected 0)-corrected 1‖ ≤ (12:ℝ)/((10^45:ℕ):ℝ) at hh
  norm_num only [Nat.cast_pow,Nat.cast_ofNat] at hh
  exact hh.trans (by norm_num)

private theorem jump_blocks : ∀ b : Fin 22, ∀ j : Fin 16,
    checkedJump (16*b.val+j.val) 51 (10^27) := by
  intro b; fin_cases b <;> decide +kernel

theorem all_dyadic_jumps (i : Fin 352) :
    ‖dyadicMatrix.mulVec (corrected i.castSucc)-corrected i.succ‖≤51/10^27 := by
  suffices h : checkedJump i.val 51 (10^27) by
    simpa only [Nat.cast_pow,Nat.cast_ofNat] using dyadic_bound (i:=i) (by decide : 0<10^27) h
  have eqn : 16*(i.val/16)+i.val%16=i.val := Nat.div_add_mod i.val 16
  rw [←eqn]
  exact jump_blocks ⟨i.val/16,by omega⟩ ⟨i.val%16,by omega⟩

#print axioms first_corrected_size
#print axioms first_dyadic_jump
#print axioms all_dyadic_jumps
end HopfSpec.LeftArcNodes
