import MatchingFrozenData

noncomputable section
namespace HopfSpec.TransitionNodes
open FrozenMatching

def centerWords : Array Nat := packed_f64_rows "../work/round2f-centers.f64le" 325 4
def blockWords : Array Nat := packed_f64_rows "../work/round2f-blocks.f64le" 324 16

def globalNode (n : Fin 325) : Fin 677 := ⟨352+n.val,by omega⟩
def globalArc (s : Fin 324) : Fin 676 := ⟨352+s.val,by omega⟩
def radius (n : Fin 325) : ℚ := nodeWeight (globalNode n)
def raw (n : Fin 325) (j : Fin 4) : ℚ :=
  rationalWord ((centerWords[n.val]! >>> (64*j.val)) % 2^64)
def center (n : Fin 325) : ProfilePoint := fun j => (raw n j : ℝ)
def rawBlock (s : Fin 324) (k j : Fin 4) : ℚ :=
  rationalWord ((blockWords[s.val]! >>> (64*(4*k.val+j.val))) % 2^64)
def block (s : Fin 324) : Matrix (Fin 4) (Fin 4) ℝ := fun k j => (rawBlock s k j : ℝ)

theorem global_entrance (s : Fin 324) : globalNode s.castSucc = (globalArc s).castSucc := rfl
theorem global_exit (s : Fin 324) : globalNode s.succ = (globalArc s).succ := rfl
theorem radius_pos (n : Fin 325) : 0<radius n := nodeWeight_pos _

set_option maxRecDepth 30000
set_option maxHeartbeats 20000000

private theorem max_component_table : ∀ n : Fin 325, ∀ j : Fin 4,
    |raw n j| ≤ raw n 2 := by decide +kernel

/-- At every stored node the (positive) residual-fuel component equals the infinity norm. -/
theorem center_norm (n : Fin 325) : ‖center n‖ = (raw n 2 : ℝ) := by
  have hk j := (Rat.cast_le (K:=ℝ)).mpr (max_component_table n j)
  simp only [Rat.cast_abs] at hk
  have nonneg : 0≤(raw n 2:ℝ) := (abs_nonneg _).trans (hk 2)
  refine le_antisymm ((pi_norm_le_iff_of_nonneg nonneg).2 (fun j => hk j)) ?_
  exact (le_abs_self _).trans (norm_le_pi_norm (center n) 2)

open private pair den in HopfSpec.LeftArcNodes.corrected in
theorem first_center : center 0 = LeftArcNodes.corrected (Fin.last 352) := by
  have verify : ∀ j : Fin 4, raw 0 j = ((pair 352).2 j : ℚ)/(den:ℚ) := by decide +kernel
  funext j
  have h := congrArg ((↑) : ℚ → ℝ) (verify j)
  simpa only [center,LeftArcNodes.corrected,Fin.val_last,Rat.cast_div,Rat.cast_intCast] using h

#print axioms center_norm
#print axioms first_center
end HopfSpec.TransitionNodes
