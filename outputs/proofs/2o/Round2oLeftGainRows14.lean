import Round2oLeftGainCore
namespace HopfSpec.FrozenMatching
set_option maxRecDepth 65536
set_option maxHeartbeats 0
private theorem part0 : ∀ t : Fin 16, leftTicks (leftGroupRow 14 ⟨0+t.val,by omega⟩) := by decide +kernel
private theorem part1 : ∀ t : Fin 16, leftTicks (leftGroupRow 14 ⟨16+t.val,by omega⟩) := by decide +kernel
private theorem part2 : ∀ t : Fin 16, leftTicks (leftGroupRow 14 ⟨32+t.val,by omega⟩) := by decide +kernel
private theorem part3 : ∀ t : Fin 16, leftTicks (leftGroupRow 14 ⟨48+t.val,by omega⟩) := by decide +kernel
theorem left_gain_group_14 (t : Fin 64) : leftTicks (leftGroupRow 14 t) := by
  let u : Fin 16 := ⟨t.val%16,Nat.mod_lt _ (by decide)⟩
  by_cases h0 : t.val < 16
  · have e : (⟨0+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ part0 u
  by_cases h1 : t.val < 32
  · have e : (⟨16+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ part1 u
  by_cases h2 : t.val < 48
  · have e : (⟨32+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ part2 u
  have e : (⟨48+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
  exact e ▸ part3 u
end HopfSpec.FrozenMatching
