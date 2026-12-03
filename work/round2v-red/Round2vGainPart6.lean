import Round2vGain
import Round2qDataRows42
namespace HopfSpec.MixedReport.LastRow
open FrozenMatching LeftArc.WeightedBatch FourGain
set_option maxHeartbeats 0
set_option maxRecDepth 10000
open private suffix raw0 raw1 raw2 raw3 from Round2qDataRows42
private theorem pass42_0 : ∀ t : Fin 16, shortGain suffix[0+t.val]! (rowWeight (leftGroupRow 42 ⟨0+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v42_0 (t : Fin 16) : gainQ (leftGroupRow 42 ⟨0+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (raw0 t)).trans_le (pass42_0 t)
private theorem pass42_1 : ∀ t : Fin 16, shortGain suffix[16+t.val]! (rowWeight (leftGroupRow 42 ⟨16+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v42_1 (t : Fin 16) : gainQ (leftGroupRow 42 ⟨16+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (raw1 t)).trans_le (pass42_1 t)
private theorem pass42_2 : ∀ t : Fin 16, shortGain suffix[32+t.val]! (rowWeight (leftGroupRow 42 ⟨32+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v42_2 (t : Fin 16) : gainQ (leftGroupRow 42 ⟨32+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (raw2 t)).trans_le (pass42_2 t)
private theorem pass42_3 : ∀ t : Fin 16, shortGain suffix[48+t.val]! (rowWeight (leftGroupRow 42 ⟨48+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v42_3 (t : Fin 16) : gainQ (leftGroupRow 42 ⟨48+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (raw3 t)).trans_le (pass42_3 t)
theorem gainBatch42 (t : Fin 64) : gainQ (leftGroupRow 42 t) ≤ 2631754 := by
  let u : Fin 16 := ⟨t.val%16,Nat.mod_lt _ (by decide)⟩
  by_cases h0 : t.val<16
  · have e : (⟨0+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ v42_0 u
  by_cases h1 : t.val<32
  · have e : (⟨16+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ v42_1 u
  by_cases h2 : t.val<48
  · have e : (⟨32+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ v42_2 u
  have e : (⟨48+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
  exact e ▸ v42_3 u
end HopfSpec.MixedReport.LastRow
