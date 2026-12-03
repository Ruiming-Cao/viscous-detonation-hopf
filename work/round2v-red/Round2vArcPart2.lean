import Round2vArcGain
import Round2qDataRows14
import Round2qDataRows15
import Round2qDataRows16
import Round2qDataRows17
import Round2qDataRows18
import Round2qDataRows19
import Round2qDataRows20
namespace HopfSpec.MixedReport.LastRow
open FrozenMatching LeftArc.WeightedBatch FourGain
set_option maxHeartbeats 0
set_option maxRecDepth 10000
open private g14_suffix g14_raw0 g14_raw1 g14_raw2 g14_raw3 from Round2qDataRows14
private theorem arc_pass14_0 : ∀ t : Fin 16, shortArcGood g14_suffix[0+t.val]! (rowWeight (leftGroupRow 14 ⟨0+t.val,by omega⟩)) := by decide +kernel
private theorem arc_v14_0 (t : Fin 16) : arcGood (leftGroupRow 14 ⟨0+t.val,by omega⟩) :=
  arc_sound _ _ (g14_raw0 t) (arc_pass14_0 t)
private theorem arc_pass14_1 : ∀ t : Fin 16, shortArcGood g14_suffix[16+t.val]! (rowWeight (leftGroupRow 14 ⟨16+t.val,by omega⟩)) := by decide +kernel
private theorem arc_v14_1 (t : Fin 16) : arcGood (leftGroupRow 14 ⟨16+t.val,by omega⟩) :=
  arc_sound _ _ (g14_raw1 t) (arc_pass14_1 t)
private theorem arc_pass14_2 : ∀ t : Fin 16, shortArcGood g14_suffix[32+t.val]! (rowWeight (leftGroupRow 14 ⟨32+t.val,by omega⟩)) := by decide +kernel
private theorem arc_v14_2 (t : Fin 16) : arcGood (leftGroupRow 14 ⟨32+t.val,by omega⟩) :=
  arc_sound _ _ (g14_raw2 t) (arc_pass14_2 t)
private theorem arc_pass14_3 : ∀ t : Fin 16, shortArcGood g14_suffix[48+t.val]! (rowWeight (leftGroupRow 14 ⟨48+t.val,by omega⟩)) := by decide +kernel
private theorem arc_v14_3 (t : Fin 16) : arcGood (leftGroupRow 14 ⟨48+t.val,by omega⟩) :=
  arc_sound _ _ (g14_raw3 t) (arc_pass14_3 t)
theorem arcGainBatch14 (t : Fin 64) : arcGood (leftGroupRow 14 t) := by
  let u : Fin 16 := ⟨t.val%16,Nat.mod_lt _ (by decide)⟩
  by_cases h0 : t.val<16
  · have e : (⟨0+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ arc_v14_0 u
  by_cases h1 : t.val<32
  · have e : (⟨16+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ arc_v14_1 u
  by_cases h2 : t.val<48
  · have e : (⟨32+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ arc_v14_2 u
  have e : (⟨48+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
  exact e ▸ arc_v14_3 u
open private g15_suffix g15_raw0 g15_raw1 g15_raw2 g15_raw3 from Round2qDataRows15
private theorem arc_pass15_0 : ∀ t : Fin 16, shortArcGood g15_suffix[0+t.val]! (rowWeight (leftGroupRow 15 ⟨0+t.val,by omega⟩)) := by decide +kernel
private theorem arc_v15_0 (t : Fin 16) : arcGood (leftGroupRow 15 ⟨0+t.val,by omega⟩) :=
  arc_sound _ _ (g15_raw0 t) (arc_pass15_0 t)
private theorem arc_pass15_1 : ∀ t : Fin 16, shortArcGood g15_suffix[16+t.val]! (rowWeight (leftGroupRow 15 ⟨16+t.val,by omega⟩)) := by decide +kernel
private theorem arc_v15_1 (t : Fin 16) : arcGood (leftGroupRow 15 ⟨16+t.val,by omega⟩) :=
  arc_sound _ _ (g15_raw1 t) (arc_pass15_1 t)
private theorem arc_pass15_2 : ∀ t : Fin 16, shortArcGood g15_suffix[32+t.val]! (rowWeight (leftGroupRow 15 ⟨32+t.val,by omega⟩)) := by decide +kernel
private theorem arc_v15_2 (t : Fin 16) : arcGood (leftGroupRow 15 ⟨32+t.val,by omega⟩) :=
  arc_sound _ _ (g15_raw2 t) (arc_pass15_2 t)
private theorem arc_pass15_3 : ∀ t : Fin 16, shortArcGood g15_suffix[48+t.val]! (rowWeight (leftGroupRow 15 ⟨48+t.val,by omega⟩)) := by decide +kernel
private theorem arc_v15_3 (t : Fin 16) : arcGood (leftGroupRow 15 ⟨48+t.val,by omega⟩) :=
  arc_sound _ _ (g15_raw3 t) (arc_pass15_3 t)
theorem arcGainBatch15 (t : Fin 64) : arcGood (leftGroupRow 15 t) := by
  let u : Fin 16 := ⟨t.val%16,Nat.mod_lt _ (by decide)⟩
  by_cases h0 : t.val<16
  · have e : (⟨0+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ arc_v15_0 u
  by_cases h1 : t.val<32
  · have e : (⟨16+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ arc_v15_1 u
  by_cases h2 : t.val<48
  · have e : (⟨32+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ arc_v15_2 u
  have e : (⟨48+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
  exact e ▸ arc_v15_3 u
open private g16_suffix g16_raw0 g16_raw1 g16_raw2 g16_raw3 from Round2qDataRows16
private theorem arc_pass16_0 : ∀ t : Fin 16, shortArcGood g16_suffix[0+t.val]! (rowWeight (leftGroupRow 16 ⟨0+t.val,by omega⟩)) := by decide +kernel
private theorem arc_v16_0 (t : Fin 16) : arcGood (leftGroupRow 16 ⟨0+t.val,by omega⟩) :=
  arc_sound _ _ (g16_raw0 t) (arc_pass16_0 t)
private theorem arc_pass16_1 : ∀ t : Fin 16, shortArcGood g16_suffix[16+t.val]! (rowWeight (leftGroupRow 16 ⟨16+t.val,by omega⟩)) := by decide +kernel
private theorem arc_v16_1 (t : Fin 16) : arcGood (leftGroupRow 16 ⟨16+t.val,by omega⟩) :=
  arc_sound _ _ (g16_raw1 t) (arc_pass16_1 t)
private theorem arc_pass16_2 : ∀ t : Fin 16, shortArcGood g16_suffix[32+t.val]! (rowWeight (leftGroupRow 16 ⟨32+t.val,by omega⟩)) := by decide +kernel
private theorem arc_v16_2 (t : Fin 16) : arcGood (leftGroupRow 16 ⟨32+t.val,by omega⟩) :=
  arc_sound _ _ (g16_raw2 t) (arc_pass16_2 t)
private theorem arc_pass16_3 : ∀ t : Fin 16, shortArcGood g16_suffix[48+t.val]! (rowWeight (leftGroupRow 16 ⟨48+t.val,by omega⟩)) := by decide +kernel
private theorem arc_v16_3 (t : Fin 16) : arcGood (leftGroupRow 16 ⟨48+t.val,by omega⟩) :=
  arc_sound _ _ (g16_raw3 t) (arc_pass16_3 t)
theorem arcGainBatch16 (t : Fin 64) : arcGood (leftGroupRow 16 t) := by
  let u : Fin 16 := ⟨t.val%16,Nat.mod_lt _ (by decide)⟩
  by_cases h0 : t.val<16
  · have e : (⟨0+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ arc_v16_0 u
  by_cases h1 : t.val<32
  · have e : (⟨16+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ arc_v16_1 u
  by_cases h2 : t.val<48
  · have e : (⟨32+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ arc_v16_2 u
  have e : (⟨48+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
  exact e ▸ arc_v16_3 u
open private g17_suffix g17_raw0 g17_raw1 g17_raw2 g17_raw3 from Round2qDataRows17
private theorem arc_pass17_0 : ∀ t : Fin 16, shortArcGood g17_suffix[0+t.val]! (rowWeight (leftGroupRow 17 ⟨0+t.val,by omega⟩)) := by decide +kernel
private theorem arc_v17_0 (t : Fin 16) : arcGood (leftGroupRow 17 ⟨0+t.val,by omega⟩) :=
  arc_sound _ _ (g17_raw0 t) (arc_pass17_0 t)
private theorem arc_pass17_1 : ∀ t : Fin 16, shortArcGood g17_suffix[16+t.val]! (rowWeight (leftGroupRow 17 ⟨16+t.val,by omega⟩)) := by decide +kernel
private theorem arc_v17_1 (t : Fin 16) : arcGood (leftGroupRow 17 ⟨16+t.val,by omega⟩) :=
  arc_sound _ _ (g17_raw1 t) (arc_pass17_1 t)
private theorem arc_pass17_2 : ∀ t : Fin 16, shortArcGood g17_suffix[32+t.val]! (rowWeight (leftGroupRow 17 ⟨32+t.val,by omega⟩)) := by decide +kernel
private theorem arc_v17_2 (t : Fin 16) : arcGood (leftGroupRow 17 ⟨32+t.val,by omega⟩) :=
  arc_sound _ _ (g17_raw2 t) (arc_pass17_2 t)
private theorem arc_pass17_3 : ∀ t : Fin 16, shortArcGood g17_suffix[48+t.val]! (rowWeight (leftGroupRow 17 ⟨48+t.val,by omega⟩)) := by decide +kernel
private theorem arc_v17_3 (t : Fin 16) : arcGood (leftGroupRow 17 ⟨48+t.val,by omega⟩) :=
  arc_sound _ _ (g17_raw3 t) (arc_pass17_3 t)
theorem arcGainBatch17 (t : Fin 64) : arcGood (leftGroupRow 17 t) := by
  let u : Fin 16 := ⟨t.val%16,Nat.mod_lt _ (by decide)⟩
  by_cases h0 : t.val<16
  · have e : (⟨0+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ arc_v17_0 u
  by_cases h1 : t.val<32
  · have e : (⟨16+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ arc_v17_1 u
  by_cases h2 : t.val<48
  · have e : (⟨32+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ arc_v17_2 u
  have e : (⟨48+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
  exact e ▸ arc_v17_3 u
open private g18_suffix g18_raw0 g18_raw1 g18_raw2 g18_raw3 from Round2qDataRows18
private theorem arc_pass18_0 : ∀ t : Fin 16, shortArcGood g18_suffix[0+t.val]! (rowWeight (leftGroupRow 18 ⟨0+t.val,by omega⟩)) := by decide +kernel
private theorem arc_v18_0 (t : Fin 16) : arcGood (leftGroupRow 18 ⟨0+t.val,by omega⟩) :=
  arc_sound _ _ (g18_raw0 t) (arc_pass18_0 t)
private theorem arc_pass18_1 : ∀ t : Fin 16, shortArcGood g18_suffix[16+t.val]! (rowWeight (leftGroupRow 18 ⟨16+t.val,by omega⟩)) := by decide +kernel
private theorem arc_v18_1 (t : Fin 16) : arcGood (leftGroupRow 18 ⟨16+t.val,by omega⟩) :=
  arc_sound _ _ (g18_raw1 t) (arc_pass18_1 t)
private theorem arc_pass18_2 : ∀ t : Fin 16, shortArcGood g18_suffix[32+t.val]! (rowWeight (leftGroupRow 18 ⟨32+t.val,by omega⟩)) := by decide +kernel
private theorem arc_v18_2 (t : Fin 16) : arcGood (leftGroupRow 18 ⟨32+t.val,by omega⟩) :=
  arc_sound _ _ (g18_raw2 t) (arc_pass18_2 t)
private theorem arc_pass18_3 : ∀ t : Fin 16, shortArcGood g18_suffix[48+t.val]! (rowWeight (leftGroupRow 18 ⟨48+t.val,by omega⟩)) := by decide +kernel
private theorem arc_v18_3 (t : Fin 16) : arcGood (leftGroupRow 18 ⟨48+t.val,by omega⟩) :=
  arc_sound _ _ (g18_raw3 t) (arc_pass18_3 t)
theorem arcGainBatch18 (t : Fin 64) : arcGood (leftGroupRow 18 t) := by
  let u : Fin 16 := ⟨t.val%16,Nat.mod_lt _ (by decide)⟩
  by_cases h0 : t.val<16
  · have e : (⟨0+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ arc_v18_0 u
  by_cases h1 : t.val<32
  · have e : (⟨16+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ arc_v18_1 u
  by_cases h2 : t.val<48
  · have e : (⟨32+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ arc_v18_2 u
  have e : (⟨48+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
  exact e ▸ arc_v18_3 u
open private g19_suffix g19_raw0 g19_raw1 g19_raw2 g19_raw3 from Round2qDataRows19
private theorem arc_pass19_0 : ∀ t : Fin 16, shortArcGood g19_suffix[0+t.val]! (rowWeight (leftGroupRow 19 ⟨0+t.val,by omega⟩)) := by decide +kernel
private theorem arc_v19_0 (t : Fin 16) : arcGood (leftGroupRow 19 ⟨0+t.val,by omega⟩) :=
  arc_sound _ _ (g19_raw0 t) (arc_pass19_0 t)
private theorem arc_pass19_1 : ∀ t : Fin 16, shortArcGood g19_suffix[16+t.val]! (rowWeight (leftGroupRow 19 ⟨16+t.val,by omega⟩)) := by decide +kernel
private theorem arc_v19_1 (t : Fin 16) : arcGood (leftGroupRow 19 ⟨16+t.val,by omega⟩) :=
  arc_sound _ _ (g19_raw1 t) (arc_pass19_1 t)
private theorem arc_pass19_2 : ∀ t : Fin 16, shortArcGood g19_suffix[32+t.val]! (rowWeight (leftGroupRow 19 ⟨32+t.val,by omega⟩)) := by decide +kernel
private theorem arc_v19_2 (t : Fin 16) : arcGood (leftGroupRow 19 ⟨32+t.val,by omega⟩) :=
  arc_sound _ _ (g19_raw2 t) (arc_pass19_2 t)
private theorem arc_pass19_3 : ∀ t : Fin 16, shortArcGood g19_suffix[48+t.val]! (rowWeight (leftGroupRow 19 ⟨48+t.val,by omega⟩)) := by decide +kernel
private theorem arc_v19_3 (t : Fin 16) : arcGood (leftGroupRow 19 ⟨48+t.val,by omega⟩) :=
  arc_sound _ _ (g19_raw3 t) (arc_pass19_3 t)
theorem arcGainBatch19 (t : Fin 64) : arcGood (leftGroupRow 19 t) := by
  let u : Fin 16 := ⟨t.val%16,Nat.mod_lt _ (by decide)⟩
  by_cases h0 : t.val<16
  · have e : (⟨0+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ arc_v19_0 u
  by_cases h1 : t.val<32
  · have e : (⟨16+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ arc_v19_1 u
  by_cases h2 : t.val<48
  · have e : (⟨32+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ arc_v19_2 u
  have e : (⟨48+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
  exact e ▸ arc_v19_3 u
open private g20_suffix g20_raw0 g20_raw1 g20_raw2 g20_raw3 from Round2qDataRows20
private theorem arc_pass20_0 : ∀ t : Fin 16, shortArcGood g20_suffix[0+t.val]! (rowWeight (leftGroupRow 20 ⟨0+t.val,by omega⟩)) := by decide +kernel
private theorem arc_v20_0 (t : Fin 16) : arcGood (leftGroupRow 20 ⟨0+t.val,by omega⟩) :=
  arc_sound _ _ (g20_raw0 t) (arc_pass20_0 t)
private theorem arc_pass20_1 : ∀ t : Fin 16, shortArcGood g20_suffix[16+t.val]! (rowWeight (leftGroupRow 20 ⟨16+t.val,by omega⟩)) := by decide +kernel
private theorem arc_v20_1 (t : Fin 16) : arcGood (leftGroupRow 20 ⟨16+t.val,by omega⟩) :=
  arc_sound _ _ (g20_raw1 t) (arc_pass20_1 t)
private theorem arc_pass20_2 : ∀ t : Fin 16, shortArcGood g20_suffix[32+t.val]! (rowWeight (leftGroupRow 20 ⟨32+t.val,by omega⟩)) := by decide +kernel
private theorem arc_v20_2 (t : Fin 16) : arcGood (leftGroupRow 20 ⟨32+t.val,by omega⟩) :=
  arc_sound _ _ (g20_raw2 t) (arc_pass20_2 t)
private theorem arc_pass20_3 : ∀ t : Fin 16, shortArcGood g20_suffix[48+t.val]! (rowWeight (leftGroupRow 20 ⟨48+t.val,by omega⟩)) := by decide +kernel
private theorem arc_v20_3 (t : Fin 16) : arcGood (leftGroupRow 20 ⟨48+t.val,by omega⟩) :=
  arc_sound _ _ (g20_raw3 t) (arc_pass20_3 t)
theorem arcGainBatch20 (t : Fin 64) : arcGood (leftGroupRow 20 t) := by
  let u : Fin 16 := ⟨t.val%16,Nat.mod_lt _ (by decide)⟩
  by_cases h0 : t.val<16
  · have e : (⟨0+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ arc_v20_0 u
  by_cases h1 : t.val<32
  · have e : (⟨16+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ arc_v20_1 u
  by_cases h2 : t.val<48
  · have e : (⟨32+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ arc_v20_2 u
  have e : (⟨48+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
  exact e ▸ arc_v20_3 u
end HopfSpec.MixedReport.LastRow
