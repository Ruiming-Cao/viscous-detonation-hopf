import Round2vArcGain
import Round2qDataRows42
namespace HopfSpec.MixedReport.LastRow
open FrozenMatching LeftArc.WeightedBatch FourGain
set_option maxHeartbeats 0
set_option maxRecDepth 10000
open private suffix raw0 raw1 raw2 raw3 from Round2qDataRows42
private theorem arc_pass42_0 : ∀ t : Fin 16, shortArcGood suffix[0+t.val]! (rowWeight (leftGroupRow 42 ⟨0+t.val,by omega⟩)) := by decide +kernel
private theorem arc_v42_0 (t : Fin 16) : arcGood (leftGroupRow 42 ⟨0+t.val,by omega⟩) :=
  arc_sound _ _ (raw0 t) (arc_pass42_0 t)
private theorem arc_pass42_1 : ∀ t : Fin 16, shortArcGood suffix[16+t.val]! (rowWeight (leftGroupRow 42 ⟨16+t.val,by omega⟩)) := by decide +kernel
private theorem arc_v42_1 (t : Fin 16) : arcGood (leftGroupRow 42 ⟨16+t.val,by omega⟩) :=
  arc_sound _ _ (raw1 t) (arc_pass42_1 t)
private theorem arc_pass42_2 : ∀ t : Fin 16, shortArcGood suffix[32+t.val]! (rowWeight (leftGroupRow 42 ⟨32+t.val,by omega⟩)) := by decide +kernel
private theorem arc_v42_2 (t : Fin 16) : arcGood (leftGroupRow 42 ⟨32+t.val,by omega⟩) :=
  arc_sound _ _ (raw2 t) (arc_pass42_2 t)
private theorem arc_pass42_3 : ∀ t : Fin 16, shortArcGood suffix[48+t.val]! (rowWeight (leftGroupRow 42 ⟨48+t.val,by omega⟩)) := by decide +kernel
private theorem arc_v42_3 (t : Fin 16) : arcGood (leftGroupRow 42 ⟨48+t.val,by omega⟩) :=
  arc_sound _ _ (raw3 t) (arc_pass42_3 t)
theorem arcGainBatch42 (t : Fin 64) : arcGood (leftGroupRow 42 t) := by
  let u : Fin 16 := ⟨t.val%16,Nat.mod_lt _ (by decide)⟩
  by_cases h0 : t.val<16
  · have e : (⟨0+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ arc_v42_0 u
  by_cases h1 : t.val<32
  · have e : (⟨16+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ arc_v42_1 u
  by_cases h2 : t.val<48
  · have e : (⟨32+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ arc_v42_2 u
  have e : (⟨48+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
  exact e ▸ arc_v42_3 u
end HopfSpec.MixedReport.LastRow
