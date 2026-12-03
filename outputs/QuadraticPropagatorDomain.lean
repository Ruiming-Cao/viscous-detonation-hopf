import TransitionNodes
import TransitionScaledFlow

noncomputable section
namespace HopfSpec.QuadraticTable
open TransitionNodes TransitionQuarter

theorem first_center_exit :
    (∀ n : Fin 152, ‖center ⟨n.val,by omega⟩‖ ≤ quarterEntry) ∧
    quarterEntry < ‖center 152‖ := by
  have inside : ∀ n : Fin 152, raw ⟨n.val,by omega⟩ 2 ≤ (2:ℚ)/10^6 := by decide +kernel
  have outside : (2:ℚ)/10^6 < raw 152 2 := by decide +kernel
  constructor
  · intro n
    rw [center_norm]
    simpa only [quarterEntry,Rat.cast_div,Rat.cast_pow,Rat.cast_ofNat] using (Rat.cast_le (K:=ℝ)).mpr (inside n)
  · rw [center_norm]
    simpa only [quarterEntry,Rat.cast_div,Rat.cast_pow,Rat.cast_ofNat] using (Rat.cast_lt (K:=ℝ)).mpr outside

theorem node_672_exit : globalNode 320 = (672 : Fin 677) ∧ (93/100:ℝ) < ‖center 320‖ := by
  refine ⟨by decide,?_⟩
  rw [center_norm]
  have h : (93/100:ℚ) < raw 320 2 := by decide +kernel
  simpa only [Rat.cast_div,Rat.cast_ofNat] using (Rat.cast_lt (K:=ℝ)).mpr h

#print axioms first_center_exit
#print axioms node_672_exit
end HopfSpec.QuadraticTable
