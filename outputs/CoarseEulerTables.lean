import CoarseEulerEntrancePart0
import CoarseEulerEntrancePart1
import CoarseEulerEntrancePart2
import CoarseEulerEntrancePart3
import CoarseEulerEntrancePart4
import CoarseEulerEntrancePart5
import CoarseEulerEntrancePart6
import CoarseEulerEntrancePart7
namespace HopfSpec.CoarseEulerData
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem entranceAll (r : Fin 256) : entranceOK r=true := by
  have h (b : Fin 8) : allN (fun j => entranceOK (entranceIndex b.val j)) 32=true := by
    fin_cases b
    · exact entrancePart0
    · exact entrancePart1
    · exact entrancePart2
    · exact entrancePart3
    · exact entrancePart4
    · exact entrancePart5
    · exact entrancePart6
    · exact entrancePart7
  let b : Fin 8 := ⟨r.val/32,by have := r.isLt; omega⟩
  let j : Fin 32 := ⟨r.val%32,Nat.mod_lt _ (by decide)⟩
  have eqn : entranceIndex b.val j.val=r := by
    apply Fin.ext
    change (32*(r.val/32)+r.val%32)%256=r.val
    omega
  have q := at_of_allN (h b) j.isLt
  rw [eqn] at q
  exact q

open TransitionNodes
theorem entrance_bounds (i : Fin 256) : ∀ k : Fin 4,
    ((entrance i k).1:ℚ)/2^42 ≤ raw (node i) k - radius (node i) ∧
    raw (node i) k + radius (node i) ≤ ((entrance i k).2:ℚ)/2^42 :=
  of_decide_eq_true (entranceAll i)
theorem entrance_mem (i : Fin 256) (x : ProfilePoint)
    (hx : ‖x - center (node i)‖ ≤ (radius (node i) : ℝ)) (k : Fin 4) :
    ((entrance i k).1:ℝ)/2^42 ≤ x k ∧ x k ≤ ((entrance i k).2:ℝ)/2^42 := by
  have h := (norm_le_pi_norm (x-center (node i)) k).trans hx
  change |x k - (raw (node i) k : ℝ)| ≤ _ at h
  have a := (Rat.cast_le (K:=ℝ)).mpr (entrance_bounds i k).1
  have b := (Rat.cast_le (K:=ℝ)).mpr (entrance_bounds i k).2
  push_cast at a b
  exact ⟨a.trans (by linarith [(abs_le.mp h).1]), (by linarith [(abs_le.mp h).2] : x k ≤ _).trans b⟩

#print axioms entrance_mem
#print axioms chain
#print axioms steps_record
end HopfSpec.CoarseEulerData
