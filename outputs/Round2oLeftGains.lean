import Round2oLeftGainRows00
import Round2oLeftGainRows01
import Round2oLeftGainRows02
import Round2oLeftGainRows03
import Round2oLeftGainRows04
import Round2oLeftGainRows05
import Round2oLeftGainRows06
import Round2oLeftGainRows07
import Round2oLeftGainRows08
import Round2oLeftGainRows09
import Round2oLeftGainRows10
import Round2oLeftGainRows11
import Round2oLeftGainRows12
import Round2oLeftGainRows13
import Round2oLeftGainRows14
import Round2oLeftGainRows15
import Round2oLeftGainRows16
import Round2oLeftGainRows17
import Round2oLeftGainRows18
import Round2oLeftGainRows19
import Round2oLeftGainRows20
import Round2oLeftGainRows21
import Round2oLeftGainRows22
import Round2oLeftGainRows23
import Round2oLeftGainRows24
import Round2oLeftGainRows25
import Round2oLeftGainRows26
import Round2oLeftGainRows27
import Round2oLeftGainRows28
import Round2oLeftGainRows29
import Round2oLeftGainRows30
import Round2oLeftGainRows31
import Round2oLeftGainRows32
import Round2oLeftGainRows33
import Round2oLeftGainRows34
import Round2oLeftGainRows35
import Round2oLeftGainRows36
import Round2oLeftGainRows37
import Round2oLeftGainRows38
import Round2oLeftGainRows39
import Round2oLeftGainRows40
import Round2oLeftGainRows41
import Round2oLeftGainRows42
noncomputable section
namespace HopfSpec.FrozenMatching
/-- Absolute amplification of the two left matching equations in every weighted output row. -/
theorem left_gains (q : Fin 2708) :
    |(entry q 0 : ℝ)| ≤ (28*10^34)*(rowWeight q : ℝ) ∧
    |(entry q 1 : ℝ)| ≤ (2*10^35)*(rowWeight q : ℝ) := by
  have table (g : Fin 43) : ∀ t : Fin 64, leftTicks (leftGroupRow g t) := by
    fin_cases g
    · exact left_gain_group_00
    · exact left_gain_group_01
    · exact left_gain_group_02
    · exact left_gain_group_03
    · exact left_gain_group_04
    · exact left_gain_group_05
    · exact left_gain_group_06
    · exact left_gain_group_07
    · exact left_gain_group_08
    · exact left_gain_group_09
    · exact left_gain_group_10
    · exact left_gain_group_11
    · exact left_gain_group_12
    · exact left_gain_group_13
    · exact left_gain_group_14
    · exact left_gain_group_15
    · exact left_gain_group_16
    · exact left_gain_group_17
    · exact left_gain_group_18
    · exact left_gain_group_19
    · exact left_gain_group_20
    · exact left_gain_group_21
    · exact left_gain_group_22
    · exact left_gain_group_23
    · exact left_gain_group_24
    · exact left_gain_group_25
    · exact left_gain_group_26
    · exact left_gain_group_27
    · exact left_gain_group_28
    · exact left_gain_group_29
    · exact left_gain_group_30
    · exact left_gain_group_31
    · exact left_gain_group_32
    · exact left_gain_group_33
    · exact left_gain_group_34
    · exact left_gain_group_35
    · exact left_gain_group_36
    · exact left_gain_group_37
    · exact left_gain_group_38
    · exact left_gain_group_39
    · exact left_gain_group_40
    · exact left_gain_group_41
    · exact left_gain_group_42
  let g : Fin 43 := ⟨q.val/64,by have := q.isLt; omega⟩
  let t : Fin 64 := ⟨q.val%64,Nat.mod_lt _ (by decide)⟩
  have eqn : leftGroupRow g t = q := Fin.ext (by change (64*(q.val/64)+q.val%64)%2708=q.val
                                                 rw [Nat.div_add_mod,Nat.mod_eq_of_lt q.isLt])
  exact left_ticks_sound q (eqn ▸ table g t)

#print axioms left_gains
end HopfSpec.FrozenMatching
