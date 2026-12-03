import Round2oLeftGainCore
namespace HopfSpec.FrozenMatching
set_option maxRecDepth 65536
set_option maxHeartbeats 0
private theorem leftPart25_0 : ∀ t : Fin 16, leftTicks (leftGroupRow 25 ⟨0+t.val,by omega⟩) := by decide +kernel
private theorem leftPart25_1 : ∀ t : Fin 16, leftTicks (leftGroupRow 25 ⟨16+t.val,by omega⟩) := by decide +kernel
private theorem leftPart25_2 : ∀ t : Fin 16, leftTicks (leftGroupRow 25 ⟨32+t.val,by omega⟩) := by decide +kernel
private theorem leftPart25_3 : ∀ t : Fin 16, leftTicks (leftGroupRow 25 ⟨48+t.val,by omega⟩) := by decide +kernel
theorem left_gain_group_25 (t : Fin 64) : leftTicks (leftGroupRow 25 t) := by
  let u : Fin 16 := ⟨t.val%16,Nat.mod_lt _ (by decide)⟩
  by_cases h0 : t.val < 16
  · have e : (⟨0+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ leftPart25_0 u
  by_cases h1 : t.val < 32
  · have e : (⟨16+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ leftPart25_1 u
  by_cases h2 : t.val < 48
  · have e : (⟨32+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ leftPart25_2 u
  have e : (⟨48+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
  exact e ▸ leftPart25_3 u
end HopfSpec.FrozenMatching
