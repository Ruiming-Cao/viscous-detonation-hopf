import Round2vArcGain
import Round2qDataRows07
import Round2qDataRows08
import Round2qDataRows09
import Round2qDataRows10
import Round2qDataRows11
import Round2qDataRows12
import Round2qDataRows13
namespace HopfSpec.MixedReport.LastRow
open FrozenMatching LeftArc.WeightedBatch FourGain
set_option maxHeartbeats 0
set_option maxRecDepth 10000
open private g07_suffix g07_raw0 g07_raw1 g07_raw2 g07_raw3 from Round2qDataRows07
private theorem arc_pass7_0 : ∀ t : Fin 16, shortArcGood g07_suffix[0+t.val]! (rowWeight (leftGroupRow 7 ⟨0+t.val,by omega⟩)) := by decide +kernel
private theorem arc_v7_0 (t : Fin 16) : arcGood (leftGroupRow 7 ⟨0+t.val,by omega⟩) :=
  arc_sound _ _ (g07_raw0 t) (arc_pass7_0 t)
private theorem arc_pass7_1 : ∀ t : Fin 16, shortArcGood g07_suffix[16+t.val]! (rowWeight (leftGroupRow 7 ⟨16+t.val,by omega⟩)) := by decide +kernel
private theorem arc_v7_1 (t : Fin 16) : arcGood (leftGroupRow 7 ⟨16+t.val,by omega⟩) :=
  arc_sound _ _ (g07_raw1 t) (arc_pass7_1 t)
private theorem arc_pass7_2 : ∀ t : Fin 16, shortArcGood g07_suffix[32+t.val]! (rowWeight (leftGroupRow 7 ⟨32+t.val,by omega⟩)) := by decide +kernel
private theorem arc_v7_2 (t : Fin 16) : arcGood (leftGroupRow 7 ⟨32+t.val,by omega⟩) :=
  arc_sound _ _ (g07_raw2 t) (arc_pass7_2 t)
private theorem arc_pass7_3 : ∀ t : Fin 16, shortArcGood g07_suffix[48+t.val]! (rowWeight (leftGroupRow 7 ⟨48+t.val,by omega⟩)) := by decide +kernel
private theorem arc_v7_3 (t : Fin 16) : arcGood (leftGroupRow 7 ⟨48+t.val,by omega⟩) :=
  arc_sound _ _ (g07_raw3 t) (arc_pass7_3 t)
theorem arcGainBatch07 (t : Fin 64) : arcGood (leftGroupRow 7 t) := by
  let u : Fin 16 := ⟨t.val%16,Nat.mod_lt _ (by decide)⟩
  by_cases h0 : t.val<16
  · have e : (⟨0+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ arc_v7_0 u
  by_cases h1 : t.val<32
  · have e : (⟨16+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ arc_v7_1 u
  by_cases h2 : t.val<48
  · have e : (⟨32+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ arc_v7_2 u
  have e : (⟨48+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
  exact e ▸ arc_v7_3 u
open private g08_suffix g08_raw0 g08_raw1 g08_raw2 g08_raw3 from Round2qDataRows08
private theorem arc_pass8_0 : ∀ t : Fin 16, shortArcGood g08_suffix[0+t.val]! (rowWeight (leftGroupRow 8 ⟨0+t.val,by omega⟩)) := by decide +kernel
private theorem arc_v8_0 (t : Fin 16) : arcGood (leftGroupRow 8 ⟨0+t.val,by omega⟩) :=
  arc_sound _ _ (g08_raw0 t) (arc_pass8_0 t)
private theorem arc_pass8_1 : ∀ t : Fin 16, shortArcGood g08_suffix[16+t.val]! (rowWeight (leftGroupRow 8 ⟨16+t.val,by omega⟩)) := by decide +kernel
private theorem arc_v8_1 (t : Fin 16) : arcGood (leftGroupRow 8 ⟨16+t.val,by omega⟩) :=
  arc_sound _ _ (g08_raw1 t) (arc_pass8_1 t)
private theorem arc_pass8_2 : ∀ t : Fin 16, shortArcGood g08_suffix[32+t.val]! (rowWeight (leftGroupRow 8 ⟨32+t.val,by omega⟩)) := by decide +kernel
private theorem arc_v8_2 (t : Fin 16) : arcGood (leftGroupRow 8 ⟨32+t.val,by omega⟩) :=
  arc_sound _ _ (g08_raw2 t) (arc_pass8_2 t)
private theorem arc_pass8_3 : ∀ t : Fin 16, shortArcGood g08_suffix[48+t.val]! (rowWeight (leftGroupRow 8 ⟨48+t.val,by omega⟩)) := by decide +kernel
private theorem arc_v8_3 (t : Fin 16) : arcGood (leftGroupRow 8 ⟨48+t.val,by omega⟩) :=
  arc_sound _ _ (g08_raw3 t) (arc_pass8_3 t)
theorem arcGainBatch08 (t : Fin 64) : arcGood (leftGroupRow 8 t) := by
  let u : Fin 16 := ⟨t.val%16,Nat.mod_lt _ (by decide)⟩
  by_cases h0 : t.val<16
  · have e : (⟨0+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ arc_v8_0 u
  by_cases h1 : t.val<32
  · have e : (⟨16+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ arc_v8_1 u
  by_cases h2 : t.val<48
  · have e : (⟨32+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ arc_v8_2 u
  have e : (⟨48+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
  exact e ▸ arc_v8_3 u
open private g09_suffix g09_raw0 g09_raw1 g09_raw2 g09_raw3 from Round2qDataRows09
private theorem arc_pass9_0 : ∀ t : Fin 16, shortArcGood g09_suffix[0+t.val]! (rowWeight (leftGroupRow 9 ⟨0+t.val,by omega⟩)) := by decide +kernel
private theorem arc_v9_0 (t : Fin 16) : arcGood (leftGroupRow 9 ⟨0+t.val,by omega⟩) :=
  arc_sound _ _ (g09_raw0 t) (arc_pass9_0 t)
private theorem arc_pass9_1 : ∀ t : Fin 16, shortArcGood g09_suffix[16+t.val]! (rowWeight (leftGroupRow 9 ⟨16+t.val,by omega⟩)) := by decide +kernel
private theorem arc_v9_1 (t : Fin 16) : arcGood (leftGroupRow 9 ⟨16+t.val,by omega⟩) :=
  arc_sound _ _ (g09_raw1 t) (arc_pass9_1 t)
private theorem arc_pass9_2 : ∀ t : Fin 16, shortArcGood g09_suffix[32+t.val]! (rowWeight (leftGroupRow 9 ⟨32+t.val,by omega⟩)) := by decide +kernel
private theorem arc_v9_2 (t : Fin 16) : arcGood (leftGroupRow 9 ⟨32+t.val,by omega⟩) :=
  arc_sound _ _ (g09_raw2 t) (arc_pass9_2 t)
private theorem arc_pass9_3 : ∀ t : Fin 16, shortArcGood g09_suffix[48+t.val]! (rowWeight (leftGroupRow 9 ⟨48+t.val,by omega⟩)) := by decide +kernel
private theorem arc_v9_3 (t : Fin 16) : arcGood (leftGroupRow 9 ⟨48+t.val,by omega⟩) :=
  arc_sound _ _ (g09_raw3 t) (arc_pass9_3 t)
theorem arcGainBatch09 (t : Fin 64) : arcGood (leftGroupRow 9 t) := by
  let u : Fin 16 := ⟨t.val%16,Nat.mod_lt _ (by decide)⟩
  by_cases h0 : t.val<16
  · have e : (⟨0+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ arc_v9_0 u
  by_cases h1 : t.val<32
  · have e : (⟨16+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ arc_v9_1 u
  by_cases h2 : t.val<48
  · have e : (⟨32+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ arc_v9_2 u
  have e : (⟨48+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
  exact e ▸ arc_v9_3 u
open private g10_suffix g10_raw0 g10_raw1 g10_raw2 g10_raw3 from Round2qDataRows10
private theorem arc_pass10_0 : ∀ t : Fin 16, shortArcGood g10_suffix[0+t.val]! (rowWeight (leftGroupRow 10 ⟨0+t.val,by omega⟩)) := by decide +kernel
private theorem arc_v10_0 (t : Fin 16) : arcGood (leftGroupRow 10 ⟨0+t.val,by omega⟩) :=
  arc_sound _ _ (g10_raw0 t) (arc_pass10_0 t)
private theorem arc_pass10_1 : ∀ t : Fin 16, shortArcGood g10_suffix[16+t.val]! (rowWeight (leftGroupRow 10 ⟨16+t.val,by omega⟩)) := by decide +kernel
private theorem arc_v10_1 (t : Fin 16) : arcGood (leftGroupRow 10 ⟨16+t.val,by omega⟩) :=
  arc_sound _ _ (g10_raw1 t) (arc_pass10_1 t)
private theorem arc_pass10_2 : ∀ t : Fin 16, shortArcGood g10_suffix[32+t.val]! (rowWeight (leftGroupRow 10 ⟨32+t.val,by omega⟩)) := by decide +kernel
private theorem arc_v10_2 (t : Fin 16) : arcGood (leftGroupRow 10 ⟨32+t.val,by omega⟩) :=
  arc_sound _ _ (g10_raw2 t) (arc_pass10_2 t)
private theorem arc_pass10_3 : ∀ t : Fin 16, shortArcGood g10_suffix[48+t.val]! (rowWeight (leftGroupRow 10 ⟨48+t.val,by omega⟩)) := by decide +kernel
private theorem arc_v10_3 (t : Fin 16) : arcGood (leftGroupRow 10 ⟨48+t.val,by omega⟩) :=
  arc_sound _ _ (g10_raw3 t) (arc_pass10_3 t)
theorem arcGainBatch10 (t : Fin 64) : arcGood (leftGroupRow 10 t) := by
  let u : Fin 16 := ⟨t.val%16,Nat.mod_lt _ (by decide)⟩
  by_cases h0 : t.val<16
  · have e : (⟨0+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ arc_v10_0 u
  by_cases h1 : t.val<32
  · have e : (⟨16+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ arc_v10_1 u
  by_cases h2 : t.val<48
  · have e : (⟨32+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ arc_v10_2 u
  have e : (⟨48+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
  exact e ▸ arc_v10_3 u
open private g11_suffix g11_raw0 g11_raw1 g11_raw2 g11_raw3 from Round2qDataRows11
private theorem arc_pass11_0 : ∀ t : Fin 16, shortArcGood g11_suffix[0+t.val]! (rowWeight (leftGroupRow 11 ⟨0+t.val,by omega⟩)) := by decide +kernel
private theorem arc_v11_0 (t : Fin 16) : arcGood (leftGroupRow 11 ⟨0+t.val,by omega⟩) :=
  arc_sound _ _ (g11_raw0 t) (arc_pass11_0 t)
private theorem arc_pass11_1 : ∀ t : Fin 16, shortArcGood g11_suffix[16+t.val]! (rowWeight (leftGroupRow 11 ⟨16+t.val,by omega⟩)) := by decide +kernel
private theorem arc_v11_1 (t : Fin 16) : arcGood (leftGroupRow 11 ⟨16+t.val,by omega⟩) :=
  arc_sound _ _ (g11_raw1 t) (arc_pass11_1 t)
private theorem arc_pass11_2 : ∀ t : Fin 16, shortArcGood g11_suffix[32+t.val]! (rowWeight (leftGroupRow 11 ⟨32+t.val,by omega⟩)) := by decide +kernel
private theorem arc_v11_2 (t : Fin 16) : arcGood (leftGroupRow 11 ⟨32+t.val,by omega⟩) :=
  arc_sound _ _ (g11_raw2 t) (arc_pass11_2 t)
private theorem arc_pass11_3 : ∀ t : Fin 16, shortArcGood g11_suffix[48+t.val]! (rowWeight (leftGroupRow 11 ⟨48+t.val,by omega⟩)) := by decide +kernel
private theorem arc_v11_3 (t : Fin 16) : arcGood (leftGroupRow 11 ⟨48+t.val,by omega⟩) :=
  arc_sound _ _ (g11_raw3 t) (arc_pass11_3 t)
theorem arcGainBatch11 (t : Fin 64) : arcGood (leftGroupRow 11 t) := by
  let u : Fin 16 := ⟨t.val%16,Nat.mod_lt _ (by decide)⟩
  by_cases h0 : t.val<16
  · have e : (⟨0+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ arc_v11_0 u
  by_cases h1 : t.val<32
  · have e : (⟨16+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ arc_v11_1 u
  by_cases h2 : t.val<48
  · have e : (⟨32+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ arc_v11_2 u
  have e : (⟨48+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
  exact e ▸ arc_v11_3 u
open private g12_suffix g12_raw0 g12_raw1 g12_raw2 g12_raw3 from Round2qDataRows12
private theorem arc_pass12_0 : ∀ t : Fin 16, shortArcGood g12_suffix[0+t.val]! (rowWeight (leftGroupRow 12 ⟨0+t.val,by omega⟩)) := by decide +kernel
private theorem arc_v12_0 (t : Fin 16) : arcGood (leftGroupRow 12 ⟨0+t.val,by omega⟩) :=
  arc_sound _ _ (g12_raw0 t) (arc_pass12_0 t)
private theorem arc_pass12_1 : ∀ t : Fin 16, shortArcGood g12_suffix[16+t.val]! (rowWeight (leftGroupRow 12 ⟨16+t.val,by omega⟩)) := by decide +kernel
private theorem arc_v12_1 (t : Fin 16) : arcGood (leftGroupRow 12 ⟨16+t.val,by omega⟩) :=
  arc_sound _ _ (g12_raw1 t) (arc_pass12_1 t)
private theorem arc_pass12_2 : ∀ t : Fin 16, shortArcGood g12_suffix[32+t.val]! (rowWeight (leftGroupRow 12 ⟨32+t.val,by omega⟩)) := by decide +kernel
private theorem arc_v12_2 (t : Fin 16) : arcGood (leftGroupRow 12 ⟨32+t.val,by omega⟩) :=
  arc_sound _ _ (g12_raw2 t) (arc_pass12_2 t)
private theorem arc_pass12_3 : ∀ t : Fin 16, shortArcGood g12_suffix[48+t.val]! (rowWeight (leftGroupRow 12 ⟨48+t.val,by omega⟩)) := by decide +kernel
private theorem arc_v12_3 (t : Fin 16) : arcGood (leftGroupRow 12 ⟨48+t.val,by omega⟩) :=
  arc_sound _ _ (g12_raw3 t) (arc_pass12_3 t)
theorem arcGainBatch12 (t : Fin 64) : arcGood (leftGroupRow 12 t) := by
  let u : Fin 16 := ⟨t.val%16,Nat.mod_lt _ (by decide)⟩
  by_cases h0 : t.val<16
  · have e : (⟨0+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ arc_v12_0 u
  by_cases h1 : t.val<32
  · have e : (⟨16+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ arc_v12_1 u
  by_cases h2 : t.val<48
  · have e : (⟨32+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ arc_v12_2 u
  have e : (⟨48+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
  exact e ▸ arc_v12_3 u
open private g13_suffix g13_raw0 g13_raw1 g13_raw2 g13_raw3 from Round2qDataRows13
private theorem arc_pass13_0 : ∀ t : Fin 16, shortArcGood g13_suffix[0+t.val]! (rowWeight (leftGroupRow 13 ⟨0+t.val,by omega⟩)) := by decide +kernel
private theorem arc_v13_0 (t : Fin 16) : arcGood (leftGroupRow 13 ⟨0+t.val,by omega⟩) :=
  arc_sound _ _ (g13_raw0 t) (arc_pass13_0 t)
private theorem arc_pass13_1 : ∀ t : Fin 16, shortArcGood g13_suffix[16+t.val]! (rowWeight (leftGroupRow 13 ⟨16+t.val,by omega⟩)) := by decide +kernel
private theorem arc_v13_1 (t : Fin 16) : arcGood (leftGroupRow 13 ⟨16+t.val,by omega⟩) :=
  arc_sound _ _ (g13_raw1 t) (arc_pass13_1 t)
private theorem arc_pass13_2 : ∀ t : Fin 16, shortArcGood g13_suffix[32+t.val]! (rowWeight (leftGroupRow 13 ⟨32+t.val,by omega⟩)) := by decide +kernel
private theorem arc_v13_2 (t : Fin 16) : arcGood (leftGroupRow 13 ⟨32+t.val,by omega⟩) :=
  arc_sound _ _ (g13_raw2 t) (arc_pass13_2 t)
private theorem arc_pass13_3 : ∀ t : Fin 16, shortArcGood g13_suffix[48+t.val]! (rowWeight (leftGroupRow 13 ⟨48+t.val,by omega⟩)) := by decide +kernel
private theorem arc_v13_3 (t : Fin 16) : arcGood (leftGroupRow 13 ⟨48+t.val,by omega⟩) :=
  arc_sound _ _ (g13_raw3 t) (arc_pass13_3 t)
theorem arcGainBatch13 (t : Fin 64) : arcGood (leftGroupRow 13 t) := by
  let u : Fin 16 := ⟨t.val%16,Nat.mod_lt _ (by decide)⟩
  by_cases h0 : t.val<16
  · have e : (⟨0+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ arc_v13_0 u
  by_cases h1 : t.val<32
  · have e : (⟨16+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ arc_v13_1 u
  by_cases h2 : t.val<48
  · have e : (⟨32+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ arc_v13_2 u
  have e : (⟨48+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
  exact e ▸ arc_v13_3 u
end HopfSpec.MixedReport.LastRow
