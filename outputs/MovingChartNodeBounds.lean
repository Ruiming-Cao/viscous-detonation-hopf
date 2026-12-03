import TransitionNodes
import BurntTightInputs

noncomputable section
namespace HopfSpec.TransitionNodes
open BurntTightInputs

set_option maxRecDepth 30000
set_option maxHeartbeats 20000000

/-- The last index is the marker at global index 672, i.e. spatial coordinate zero. -/
private theorem margins : ∀ n : Fin 321, let i : Fin 325 := ⟨n.val,by omega⟩
    (10663/100000:ℚ) ≤ vol.fst + raw i 0 - radius i ∧
    (23152/100000:ℚ) ≤ temp.fst + raw i 1 - radius i - 83/1250 := by decide +kernel

theorem chart_margins_through_zero (n : Fin 325) (hn : n.val≤320) {x : ProfilePoint}
    (hx : ‖x-center n‖≤(radius n:ℝ)) :
    10663/100000 ≤ zndVolume 0+x 0 ∧
    23152/100000 ≤ zndTemperature 0+x 1-ignitionTemp := by
  have pairs := margins ⟨n.val,by omega⟩
  change (10663/100000:ℚ) ≤ vol.fst + raw n 0 - radius n ∧
    (23152/100000:ℚ) ≤ temp.fst + raw n 1 - radius n - 83/1250 at pairs
  have vh := (Rat.cast_le (K:=ℝ)).mpr pairs.1
  have th := (Rat.cast_le (K:=ℝ)).mpr pairs.2
  push_cast at vh th
  have displacement (j : Fin 4) : |x j-(raw n j:ℝ)| ≤ (radius n:ℝ) :=
    (norm_le_pi_norm (x-center n) j).trans hx
  constructor
  · linarith only [vh,volume_ok.1,(abs_le.mp (displacement 0)).1]
  · unfold ignitionTemp
    linarith only [th,temperature_ok.1,(abs_le.mp (displacement 1)).1]

#print axioms chart_margins_through_zero
end HopfSpec.TransitionNodes
