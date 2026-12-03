import Round2oLeftGainCore
namespace HopfSpec.FrozenMatching
set_option maxRecDepth 65536
set_option maxHeartbeats 0
private theorem leftPart33_0 : ∀ t : Fin 16, leftTicks (leftGroupRow 33 ⟨0+t.val,by omega⟩) := by decide +kernel
private theorem leftPart33_1 : ∀ t : Fin 16, leftTicks (leftGroupRow 33 ⟨16+t.val,by omega⟩) := by decide +kernel
private theorem leftPart33_2 : ∀ t : Fin 16, leftTicks (leftGroupRow 33 ⟨32+t.val,by omega⟩) := by decide +kernel
private theorem leftPart33_3 : ∀ t : Fin 16, leftTicks (leftGroupRow 33 ⟨48+t.val,by omega⟩) := by decide +kernel
theorem left_gain_group_33 (t : Fin 64) : leftTicks (leftGroupRow 33 t) := by
  let u : Fin 16 := ⟨t.val%16,Nat.mod_lt _ (by decide)⟩
  by_cases h0 : t.val < 16
  · have e : (⟨0+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ leftPart33_0 u
  by_cases h1 : t.val < 32
  · have e : (⟨16+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ leftPart33_1 u
  by_cases h2 : t.val < 48
  · have e : (⟨32+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ leftPart33_2 u
  have e : (⟨48+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
  exact e ▸ leftPart33_3 u
end HopfSpec.FrozenMatching
