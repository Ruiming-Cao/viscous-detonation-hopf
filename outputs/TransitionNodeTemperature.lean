import TransitionNodes
import BurntTightInputs

noncomputable section
namespace HopfSpec.TransitionNodes
open BurntTightInputs

set_option maxRecDepth 30000
set_option maxHeartbeats 20000000

private theorem hot_codes : ∀ n : Fin 322, let i : Fin 325 := ⟨n.val,by omega⟩
    (1/5000:ℚ) ≤ temp.fst + raw i 1 - radius i - 83/1250 := by decide +kernel

private theorem cold_codes : ∀ n : Fin 3, let i : Fin 325 := ⟨322+n.val,by omega⟩
    temp.snd + raw i 1 + radius i - 83/1250 ≤ (-1/250:ℚ) := by decide +kernel

private theorem energy_displacement {n : Fin 325} {x : ProfilePoint}
    (hx : ‖x-center n‖≤(radius n:ℝ)) : |x 1-(raw n 1:ℝ)| ≤ (radius n:ℝ) :=
  (norm_le_pi_norm (x-center n) 1).trans hx

/-- Temperature margin throughout each of the first 322 frozen node boxes. -/
theorem hot_node (n : Fin 325) (hn : n.val<322) {x : ProfilePoint}
    (hx : ‖x-center n‖≤(radius n:ℝ)) :
    1/5000 ≤ zndTemperature 0+x 1-ignitionTemp := by
  have h := (Rat.cast_le (K:=ℝ)).mpr (hot_codes ⟨n.val,hn⟩)
  change ((1/5000:ℚ):ℝ) ≤ ((temp.fst+raw n 1-radius n-83/1250:ℚ):ℝ) at h
  push_cast at h
  have d := (abs_le.mp (energy_displacement hx)).1
  unfold ignitionTemp
  linarith only [h,d,temperature_ok.1]

/-- The last three frozen node boxes are entirely below the ignition temperature. -/
theorem cold_node (n : Fin 325) (hn : 322≤n.val) {x : ProfilePoint}
    (hx : ‖x-center n‖≤(radius n:ℝ)) :
    zndTemperature 0+x 1-ignitionTemp ≤ -1/250 := by
  let j : Fin 3 := ⟨n.val-322,by omega⟩
  have eqn : (⟨322+j.val,by dsimp [j]; omega⟩ : Fin 325) = n := Fin.ext (by dsimp [j]; omega)
  have q := cold_codes j
  dsimp only at q
  rw [eqn] at q
  have h := (Rat.cast_le (K:=ℝ)).mpr q
  push_cast at h
  have d := (abs_le.mp (energy_displacement hx)).2
  unfold ignitionTemp
  linarith only [h,d,temperature_ok.2]

#print axioms hot_node
#print axioms cold_node
end HopfSpec.TransitionNodes
