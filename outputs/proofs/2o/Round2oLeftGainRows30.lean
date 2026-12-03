import Round2oLeftGainCore
namespace HopfSpec.FrozenMatching
set_option maxRecDepth 65536
set_option maxHeartbeats 0
private theorem leftPart30_0 : ∀ t : Fin 16, leftTicks (leftGroupRow 30 ⟨0+t.val,by omega⟩) := by decide +kernel
private theorem leftPart30_1 : ∀ t : Fin 16, leftTicks (leftGroupRow 30 ⟨16+t.val,by omega⟩) := by decide +kernel
private theorem leftPart30_2 : ∀ t : Fin 16, leftTicks (leftGroupRow 30 ⟨32+t.val,by omega⟩) := by decide +kernel
private theorem leftPart30_3 : ∀ t : Fin 16, leftTicks (leftGroupRow 30 ⟨48+t.val,by omega⟩) := by decide +kernel
theorem left_gain_group_30 (t : Fin 64) : leftTicks (leftGroupRow 30 t) := by
  let u : Fin 16 := ⟨t.val%16,Nat.mod_lt _ (by decide)⟩
  by_cases h0 : t.val < 16
  · have e : (⟨0+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ leftPart30_0 u
  by_cases h1 : t.val < 32
  · have e : (⟨16+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ leftPart30_1 u
  by_cases h2 : t.val < 48
  · have e : (⟨32+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ leftPart30_2 u
  have e : (⟨48+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
  exact e ▸ leftPart30_3 u
end HopfSpec.FrozenMatching
