import Round2vArcGain
import Round2qDataRows21
import Round2qDataRows22
import Round2qDataRows23
import Round2qDataRows24
import Round2qDataRows25
import Round2qDataRows26
import Round2qDataRows27
namespace HopfSpec.MixedReport.LastRow
open FrozenMatching LeftArc.WeightedBatch FourGain
set_option maxHeartbeats 0
set_option maxRecDepth 10000
open private g21_suffix g21_raw0 g21_raw1 g21_raw2 g21_raw3 from Round2qDataRows21
private theorem arc_pass21_0 : ∀ t : Fin 16, shortArcGood g21_suffix[0+t.val]! (rowWeight (leftGroupRow 21 ⟨0+t.val,by omega⟩)) := by decide +kernel
private theorem arc_v21_0 (t : Fin 16) : arcGood (leftGroupRow 21 ⟨0+t.val,by omega⟩) :=
  arc_sound _ _ (g21_raw0 t) (arc_pass21_0 t)
private theorem arc_pass21_1 : ∀ t : Fin 16, shortArcGood g21_suffix[16+t.val]! (rowWeight (leftGroupRow 21 ⟨16+t.val,by omega⟩)) := by decide +kernel
private theorem arc_v21_1 (t : Fin 16) : arcGood (leftGroupRow 21 ⟨16+t.val,by omega⟩) :=
  arc_sound _ _ (g21_raw1 t) (arc_pass21_1 t)
private theorem arc_pass21_2 : ∀ t : Fin 16, shortArcGood g21_suffix[32+t.val]! (rowWeight (leftGroupRow 21 ⟨32+t.val,by omega⟩)) := by decide +kernel
private theorem arc_v21_2 (t : Fin 16) : arcGood (leftGroupRow 21 ⟨32+t.val,by omega⟩) :=
  arc_sound _ _ (g21_raw2 t) (arc_pass21_2 t)
private theorem arc_pass21_3 : ∀ t : Fin 16, shortArcGood g21_suffix[48+t.val]! (rowWeight (leftGroupRow 21 ⟨48+t.val,by omega⟩)) := by decide +kernel
private theorem arc_v21_3 (t : Fin 16) : arcGood (leftGroupRow 21 ⟨48+t.val,by omega⟩) :=
  arc_sound _ _ (g21_raw3 t) (arc_pass21_3 t)
theorem arcGainBatch21 (t : Fin 64) : arcGood (leftGroupRow 21 t) := by
  let u : Fin 16 := ⟨t.val%16,Nat.mod_lt _ (by decide)⟩
  by_cases h0 : t.val<16
  · have e : (⟨0+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ arc_v21_0 u
  by_cases h1 : t.val<32
  · have e : (⟨16+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ arc_v21_1 u
  by_cases h2 : t.val<48
  · have e : (⟨32+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ arc_v21_2 u
  have e : (⟨48+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
  exact e ▸ arc_v21_3 u
open private g22_suffix g22_raw0 g22_raw1 g22_raw2 g22_raw3 from Round2qDataRows22
private theorem arc_pass22_0 : ∀ t : Fin 16, shortArcGood g22_suffix[0+t.val]! (rowWeight (leftGroupRow 22 ⟨0+t.val,by omega⟩)) := by decide +kernel
private theorem arc_v22_0 (t : Fin 16) : arcGood (leftGroupRow 22 ⟨0+t.val,by omega⟩) :=
  arc_sound _ _ (g22_raw0 t) (arc_pass22_0 t)
private theorem arc_pass22_1 : ∀ t : Fin 16, shortArcGood g22_suffix[16+t.val]! (rowWeight (leftGroupRow 22 ⟨16+t.val,by omega⟩)) := by decide +kernel
private theorem arc_v22_1 (t : Fin 16) : arcGood (leftGroupRow 22 ⟨16+t.val,by omega⟩) :=
  arc_sound _ _ (g22_raw1 t) (arc_pass22_1 t)
private theorem arc_pass22_2 : ∀ t : Fin 16, shortArcGood g22_suffix[32+t.val]! (rowWeight (leftGroupRow 22 ⟨32+t.val,by omega⟩)) := by decide +kernel
private theorem arc_v22_2 (t : Fin 16) : arcGood (leftGroupRow 22 ⟨32+t.val,by omega⟩) :=
  arc_sound _ _ (g22_raw2 t) (arc_pass22_2 t)
private theorem arc_pass22_3 : ∀ t : Fin 16, shortArcGood g22_suffix[48+t.val]! (rowWeight (leftGroupRow 22 ⟨48+t.val,by omega⟩)) := by decide +kernel
private theorem arc_v22_3 (t : Fin 16) : arcGood (leftGroupRow 22 ⟨48+t.val,by omega⟩) :=
  arc_sound _ _ (g22_raw3 t) (arc_pass22_3 t)
theorem arcGainBatch22 (t : Fin 64) : arcGood (leftGroupRow 22 t) := by
  let u : Fin 16 := ⟨t.val%16,Nat.mod_lt _ (by decide)⟩
  by_cases h0 : t.val<16
  · have e : (⟨0+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ arc_v22_0 u
  by_cases h1 : t.val<32
  · have e : (⟨16+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ arc_v22_1 u
  by_cases h2 : t.val<48
  · have e : (⟨32+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ arc_v22_2 u
  have e : (⟨48+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
  exact e ▸ arc_v22_3 u
open private g23_suffix g23_raw0 g23_raw1 g23_raw2 g23_raw3 from Round2qDataRows23
private theorem arc_pass23_0 : ∀ t : Fin 16, shortArcGood g23_suffix[0+t.val]! (rowWeight (leftGroupRow 23 ⟨0+t.val,by omega⟩)) := by decide +kernel
private theorem arc_v23_0 (t : Fin 16) : arcGood (leftGroupRow 23 ⟨0+t.val,by omega⟩) :=
  arc_sound _ _ (g23_raw0 t) (arc_pass23_0 t)
private theorem arc_pass23_1 : ∀ t : Fin 16, shortArcGood g23_suffix[16+t.val]! (rowWeight (leftGroupRow 23 ⟨16+t.val,by omega⟩)) := by decide +kernel
private theorem arc_v23_1 (t : Fin 16) : arcGood (leftGroupRow 23 ⟨16+t.val,by omega⟩) :=
  arc_sound _ _ (g23_raw1 t) (arc_pass23_1 t)
private theorem arc_pass23_2 : ∀ t : Fin 16, shortArcGood g23_suffix[32+t.val]! (rowWeight (leftGroupRow 23 ⟨32+t.val,by omega⟩)) := by decide +kernel
private theorem arc_v23_2 (t : Fin 16) : arcGood (leftGroupRow 23 ⟨32+t.val,by omega⟩) :=
  arc_sound _ _ (g23_raw2 t) (arc_pass23_2 t)
private theorem arc_pass23_3 : ∀ t : Fin 16, shortArcGood g23_suffix[48+t.val]! (rowWeight (leftGroupRow 23 ⟨48+t.val,by omega⟩)) := by decide +kernel
private theorem arc_v23_3 (t : Fin 16) : arcGood (leftGroupRow 23 ⟨48+t.val,by omega⟩) :=
  arc_sound _ _ (g23_raw3 t) (arc_pass23_3 t)
theorem arcGainBatch23 (t : Fin 64) : arcGood (leftGroupRow 23 t) := by
  let u : Fin 16 := ⟨t.val%16,Nat.mod_lt _ (by decide)⟩
  by_cases h0 : t.val<16
  · have e : (⟨0+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ arc_v23_0 u
  by_cases h1 : t.val<32
  · have e : (⟨16+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ arc_v23_1 u
  by_cases h2 : t.val<48
  · have e : (⟨32+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ arc_v23_2 u
  have e : (⟨48+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
  exact e ▸ arc_v23_3 u
open private g24_suffix g24_raw0 g24_raw1 g24_raw2 g24_raw3 from Round2qDataRows24
private theorem arc_pass24_0 : ∀ t : Fin 16, shortArcGood g24_suffix[0+t.val]! (rowWeight (leftGroupRow 24 ⟨0+t.val,by omega⟩)) := by decide +kernel
private theorem arc_v24_0 (t : Fin 16) : arcGood (leftGroupRow 24 ⟨0+t.val,by omega⟩) :=
  arc_sound _ _ (g24_raw0 t) (arc_pass24_0 t)
private theorem arc_pass24_1 : ∀ t : Fin 16, shortArcGood g24_suffix[16+t.val]! (rowWeight (leftGroupRow 24 ⟨16+t.val,by omega⟩)) := by decide +kernel
private theorem arc_v24_1 (t : Fin 16) : arcGood (leftGroupRow 24 ⟨16+t.val,by omega⟩) :=
  arc_sound _ _ (g24_raw1 t) (arc_pass24_1 t)
private theorem arc_pass24_2 : ∀ t : Fin 16, shortArcGood g24_suffix[32+t.val]! (rowWeight (leftGroupRow 24 ⟨32+t.val,by omega⟩)) := by decide +kernel
private theorem arc_v24_2 (t : Fin 16) : arcGood (leftGroupRow 24 ⟨32+t.val,by omega⟩) :=
  arc_sound _ _ (g24_raw2 t) (arc_pass24_2 t)
private theorem arc_pass24_3 : ∀ t : Fin 16, shortArcGood g24_suffix[48+t.val]! (rowWeight (leftGroupRow 24 ⟨48+t.val,by omega⟩)) := by decide +kernel
private theorem arc_v24_3 (t : Fin 16) : arcGood (leftGroupRow 24 ⟨48+t.val,by omega⟩) :=
  arc_sound _ _ (g24_raw3 t) (arc_pass24_3 t)
theorem arcGainBatch24 (t : Fin 64) : arcGood (leftGroupRow 24 t) := by
  let u : Fin 16 := ⟨t.val%16,Nat.mod_lt _ (by decide)⟩
  by_cases h0 : t.val<16
  · have e : (⟨0+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ arc_v24_0 u
  by_cases h1 : t.val<32
  · have e : (⟨16+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ arc_v24_1 u
  by_cases h2 : t.val<48
  · have e : (⟨32+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ arc_v24_2 u
  have e : (⟨48+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
  exact e ▸ arc_v24_3 u
open private g25_suffix g25_raw0 g25_raw1 g25_raw2 g25_raw3 from Round2qDataRows25
private theorem arc_pass25_0 : ∀ t : Fin 16, shortArcGood g25_suffix[0+t.val]! (rowWeight (leftGroupRow 25 ⟨0+t.val,by omega⟩)) := by decide +kernel
private theorem arc_v25_0 (t : Fin 16) : arcGood (leftGroupRow 25 ⟨0+t.val,by omega⟩) :=
  arc_sound _ _ (g25_raw0 t) (arc_pass25_0 t)
private theorem arc_pass25_1 : ∀ t : Fin 16, shortArcGood g25_suffix[16+t.val]! (rowWeight (leftGroupRow 25 ⟨16+t.val,by omega⟩)) := by decide +kernel
private theorem arc_v25_1 (t : Fin 16) : arcGood (leftGroupRow 25 ⟨16+t.val,by omega⟩) :=
  arc_sound _ _ (g25_raw1 t) (arc_pass25_1 t)
private theorem arc_pass25_2 : ∀ t : Fin 16, shortArcGood g25_suffix[32+t.val]! (rowWeight (leftGroupRow 25 ⟨32+t.val,by omega⟩)) := by decide +kernel
private theorem arc_v25_2 (t : Fin 16) : arcGood (leftGroupRow 25 ⟨32+t.val,by omega⟩) :=
  arc_sound _ _ (g25_raw2 t) (arc_pass25_2 t)
private theorem arc_pass25_3 : ∀ t : Fin 16, shortArcGood g25_suffix[48+t.val]! (rowWeight (leftGroupRow 25 ⟨48+t.val,by omega⟩)) := by decide +kernel
private theorem arc_v25_3 (t : Fin 16) : arcGood (leftGroupRow 25 ⟨48+t.val,by omega⟩) :=
  arc_sound _ _ (g25_raw3 t) (arc_pass25_3 t)
theorem arcGainBatch25 (t : Fin 64) : arcGood (leftGroupRow 25 t) := by
  let u : Fin 16 := ⟨t.val%16,Nat.mod_lt _ (by decide)⟩
  by_cases h0 : t.val<16
  · have e : (⟨0+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ arc_v25_0 u
  by_cases h1 : t.val<32
  · have e : (⟨16+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ arc_v25_1 u
  by_cases h2 : t.val<48
  · have e : (⟨32+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ arc_v25_2 u
  have e : (⟨48+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
  exact e ▸ arc_v25_3 u
open private g26_suffix g26_raw0 g26_raw1 g26_raw2 g26_raw3 from Round2qDataRows26
private theorem arc_pass26_0 : ∀ t : Fin 16, shortArcGood g26_suffix[0+t.val]! (rowWeight (leftGroupRow 26 ⟨0+t.val,by omega⟩)) := by decide +kernel
private theorem arc_v26_0 (t : Fin 16) : arcGood (leftGroupRow 26 ⟨0+t.val,by omega⟩) :=
  arc_sound _ _ (g26_raw0 t) (arc_pass26_0 t)
private theorem arc_pass26_1 : ∀ t : Fin 16, shortArcGood g26_suffix[16+t.val]! (rowWeight (leftGroupRow 26 ⟨16+t.val,by omega⟩)) := by decide +kernel
private theorem arc_v26_1 (t : Fin 16) : arcGood (leftGroupRow 26 ⟨16+t.val,by omega⟩) :=
  arc_sound _ _ (g26_raw1 t) (arc_pass26_1 t)
private theorem arc_pass26_2 : ∀ t : Fin 16, shortArcGood g26_suffix[32+t.val]! (rowWeight (leftGroupRow 26 ⟨32+t.val,by omega⟩)) := by decide +kernel
private theorem arc_v26_2 (t : Fin 16) : arcGood (leftGroupRow 26 ⟨32+t.val,by omega⟩) :=
  arc_sound _ _ (g26_raw2 t) (arc_pass26_2 t)
private theorem arc_pass26_3 : ∀ t : Fin 16, shortArcGood g26_suffix[48+t.val]! (rowWeight (leftGroupRow 26 ⟨48+t.val,by omega⟩)) := by decide +kernel
private theorem arc_v26_3 (t : Fin 16) : arcGood (leftGroupRow 26 ⟨48+t.val,by omega⟩) :=
  arc_sound _ _ (g26_raw3 t) (arc_pass26_3 t)
theorem arcGainBatch26 (t : Fin 64) : arcGood (leftGroupRow 26 t) := by
  let u : Fin 16 := ⟨t.val%16,Nat.mod_lt _ (by decide)⟩
  by_cases h0 : t.val<16
  · have e : (⟨0+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ arc_v26_0 u
  by_cases h1 : t.val<32
  · have e : (⟨16+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ arc_v26_1 u
  by_cases h2 : t.val<48
  · have e : (⟨32+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ arc_v26_2 u
  have e : (⟨48+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
  exact e ▸ arc_v26_3 u
open private g27_suffix g27_raw0 g27_raw1 g27_raw2 g27_raw3 from Round2qDataRows27
private theorem arc_pass27_0 : ∀ t : Fin 16, shortArcGood g27_suffix[0+t.val]! (rowWeight (leftGroupRow 27 ⟨0+t.val,by omega⟩)) := by decide +kernel
private theorem arc_v27_0 (t : Fin 16) : arcGood (leftGroupRow 27 ⟨0+t.val,by omega⟩) :=
  arc_sound _ _ (g27_raw0 t) (arc_pass27_0 t)
private theorem arc_pass27_1 : ∀ t : Fin 16, shortArcGood g27_suffix[16+t.val]! (rowWeight (leftGroupRow 27 ⟨16+t.val,by omega⟩)) := by decide +kernel
private theorem arc_v27_1 (t : Fin 16) : arcGood (leftGroupRow 27 ⟨16+t.val,by omega⟩) :=
  arc_sound _ _ (g27_raw1 t) (arc_pass27_1 t)
private theorem arc_pass27_2 : ∀ t : Fin 16, shortArcGood g27_suffix[32+t.val]! (rowWeight (leftGroupRow 27 ⟨32+t.val,by omega⟩)) := by decide +kernel
private theorem arc_v27_2 (t : Fin 16) : arcGood (leftGroupRow 27 ⟨32+t.val,by omega⟩) :=
  arc_sound _ _ (g27_raw2 t) (arc_pass27_2 t)
private theorem arc_pass27_3 : ∀ t : Fin 16, shortArcGood g27_suffix[48+t.val]! (rowWeight (leftGroupRow 27 ⟨48+t.val,by omega⟩)) := by decide +kernel
private theorem arc_v27_3 (t : Fin 16) : arcGood (leftGroupRow 27 ⟨48+t.val,by omega⟩) :=
  arc_sound _ _ (g27_raw3 t) (arc_pass27_3 t)
theorem arcGainBatch27 (t : Fin 64) : arcGood (leftGroupRow 27 t) := by
  let u : Fin 16 := ⟨t.val%16,Nat.mod_lt _ (by decide)⟩
  by_cases h0 : t.val<16
  · have e : (⟨0+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ arc_v27_0 u
  by_cases h1 : t.val<32
  · have e : (⟨16+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ arc_v27_1 u
  by_cases h2 : t.val<48
  · have e : (⟨32+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ arc_v27_2 u
  have e : (⟨48+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
  exact e ▸ arc_v27_3 u
end HopfSpec.MixedReport.LastRow
