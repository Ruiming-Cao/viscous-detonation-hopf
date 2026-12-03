import Round2vArcGain
import Round2qDataRows35
import Round2qDataRows36
import Round2qDataRows37
import Round2qDataRows38
import Round2qDataRows39
import Round2qDataRows40
import Round2qDataRows41
namespace HopfSpec.MixedReport.LastRow
open FrozenMatching LeftArc.WeightedBatch FourGain
set_option maxHeartbeats 0
set_option maxRecDepth 10000
open private g35_suffix g35_raw0 g35_raw1 g35_raw2 g35_raw3 from Round2qDataRows35
private theorem arc_pass35_0 : ∀ t : Fin 16, shortArcGood g35_suffix[0+t.val]! (rowWeight (leftGroupRow 35 ⟨0+t.val,by omega⟩)) := by decide +kernel
private theorem arc_v35_0 (t : Fin 16) : arcGood (leftGroupRow 35 ⟨0+t.val,by omega⟩) :=
  arc_sound _ _ (g35_raw0 t) (arc_pass35_0 t)
private theorem arc_pass35_1 : ∀ t : Fin 16, shortArcGood g35_suffix[16+t.val]! (rowWeight (leftGroupRow 35 ⟨16+t.val,by omega⟩)) := by decide +kernel
private theorem arc_v35_1 (t : Fin 16) : arcGood (leftGroupRow 35 ⟨16+t.val,by omega⟩) :=
  arc_sound _ _ (g35_raw1 t) (arc_pass35_1 t)
private theorem arc_pass35_2 : ∀ t : Fin 16, shortArcGood g35_suffix[32+t.val]! (rowWeight (leftGroupRow 35 ⟨32+t.val,by omega⟩)) := by decide +kernel
private theorem arc_v35_2 (t : Fin 16) : arcGood (leftGroupRow 35 ⟨32+t.val,by omega⟩) :=
  arc_sound _ _ (g35_raw2 t) (arc_pass35_2 t)
private theorem arc_pass35_3 : ∀ t : Fin 16, shortArcGood g35_suffix[48+t.val]! (rowWeight (leftGroupRow 35 ⟨48+t.val,by omega⟩)) := by decide +kernel
private theorem arc_v35_3 (t : Fin 16) : arcGood (leftGroupRow 35 ⟨48+t.val,by omega⟩) :=
  arc_sound _ _ (g35_raw3 t) (arc_pass35_3 t)
theorem arcGainBatch35 (t : Fin 64) : arcGood (leftGroupRow 35 t) := by
  let u : Fin 16 := ⟨t.val%16,Nat.mod_lt _ (by decide)⟩
  by_cases h0 : t.val<16
  · have e : (⟨0+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ arc_v35_0 u
  by_cases h1 : t.val<32
  · have e : (⟨16+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ arc_v35_1 u
  by_cases h2 : t.val<48
  · have e : (⟨32+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ arc_v35_2 u
  have e : (⟨48+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
  exact e ▸ arc_v35_3 u
open private g36_suffix g36_raw0 g36_raw1 g36_raw2 g36_raw3 from Round2qDataRows36
private theorem arc_pass36_0 : ∀ t : Fin 16, shortArcGood g36_suffix[0+t.val]! (rowWeight (leftGroupRow 36 ⟨0+t.val,by omega⟩)) := by decide +kernel
private theorem arc_v36_0 (t : Fin 16) : arcGood (leftGroupRow 36 ⟨0+t.val,by omega⟩) :=
  arc_sound _ _ (g36_raw0 t) (arc_pass36_0 t)
private theorem arc_pass36_1 : ∀ t : Fin 16, shortArcGood g36_suffix[16+t.val]! (rowWeight (leftGroupRow 36 ⟨16+t.val,by omega⟩)) := by decide +kernel
private theorem arc_v36_1 (t : Fin 16) : arcGood (leftGroupRow 36 ⟨16+t.val,by omega⟩) :=
  arc_sound _ _ (g36_raw1 t) (arc_pass36_1 t)
private theorem arc_pass36_2 : ∀ t : Fin 16, shortArcGood g36_suffix[32+t.val]! (rowWeight (leftGroupRow 36 ⟨32+t.val,by omega⟩)) := by decide +kernel
private theorem arc_v36_2 (t : Fin 16) : arcGood (leftGroupRow 36 ⟨32+t.val,by omega⟩) :=
  arc_sound _ _ (g36_raw2 t) (arc_pass36_2 t)
private theorem arc_pass36_3 : ∀ t : Fin 16, shortArcGood g36_suffix[48+t.val]! (rowWeight (leftGroupRow 36 ⟨48+t.val,by omega⟩)) := by decide +kernel
private theorem arc_v36_3 (t : Fin 16) : arcGood (leftGroupRow 36 ⟨48+t.val,by omega⟩) :=
  arc_sound _ _ (g36_raw3 t) (arc_pass36_3 t)
theorem arcGainBatch36 (t : Fin 64) : arcGood (leftGroupRow 36 t) := by
  let u : Fin 16 := ⟨t.val%16,Nat.mod_lt _ (by decide)⟩
  by_cases h0 : t.val<16
  · have e : (⟨0+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ arc_v36_0 u
  by_cases h1 : t.val<32
  · have e : (⟨16+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ arc_v36_1 u
  by_cases h2 : t.val<48
  · have e : (⟨32+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ arc_v36_2 u
  have e : (⟨48+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
  exact e ▸ arc_v36_3 u
open private g37_suffix g37_raw0 g37_raw1 g37_raw2 g37_raw3 from Round2qDataRows37
private theorem arc_pass37_0 : ∀ t : Fin 16, shortArcGood g37_suffix[0+t.val]! (rowWeight (leftGroupRow 37 ⟨0+t.val,by omega⟩)) := by decide +kernel
private theorem arc_v37_0 (t : Fin 16) : arcGood (leftGroupRow 37 ⟨0+t.val,by omega⟩) :=
  arc_sound _ _ (g37_raw0 t) (arc_pass37_0 t)
private theorem arc_pass37_1 : ∀ t : Fin 16, shortArcGood g37_suffix[16+t.val]! (rowWeight (leftGroupRow 37 ⟨16+t.val,by omega⟩)) := by decide +kernel
private theorem arc_v37_1 (t : Fin 16) : arcGood (leftGroupRow 37 ⟨16+t.val,by omega⟩) :=
  arc_sound _ _ (g37_raw1 t) (arc_pass37_1 t)
private theorem arc_pass37_2 : ∀ t : Fin 16, shortArcGood g37_suffix[32+t.val]! (rowWeight (leftGroupRow 37 ⟨32+t.val,by omega⟩)) := by decide +kernel
private theorem arc_v37_2 (t : Fin 16) : arcGood (leftGroupRow 37 ⟨32+t.val,by omega⟩) :=
  arc_sound _ _ (g37_raw2 t) (arc_pass37_2 t)
private theorem arc_pass37_3 : ∀ t : Fin 16, shortArcGood g37_suffix[48+t.val]! (rowWeight (leftGroupRow 37 ⟨48+t.val,by omega⟩)) := by decide +kernel
private theorem arc_v37_3 (t : Fin 16) : arcGood (leftGroupRow 37 ⟨48+t.val,by omega⟩) :=
  arc_sound _ _ (g37_raw3 t) (arc_pass37_3 t)
theorem arcGainBatch37 (t : Fin 64) : arcGood (leftGroupRow 37 t) := by
  let u : Fin 16 := ⟨t.val%16,Nat.mod_lt _ (by decide)⟩
  by_cases h0 : t.val<16
  · have e : (⟨0+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ arc_v37_0 u
  by_cases h1 : t.val<32
  · have e : (⟨16+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ arc_v37_1 u
  by_cases h2 : t.val<48
  · have e : (⟨32+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ arc_v37_2 u
  have e : (⟨48+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
  exact e ▸ arc_v37_3 u
open private g38_suffix g38_raw0 g38_raw1 g38_raw2 g38_raw3 from Round2qDataRows38
private theorem arc_pass38_0 : ∀ t : Fin 16, shortArcGood g38_suffix[0+t.val]! (rowWeight (leftGroupRow 38 ⟨0+t.val,by omega⟩)) := by decide +kernel
private theorem arc_v38_0 (t : Fin 16) : arcGood (leftGroupRow 38 ⟨0+t.val,by omega⟩) :=
  arc_sound _ _ (g38_raw0 t) (arc_pass38_0 t)
private theorem arc_pass38_1 : ∀ t : Fin 16, shortArcGood g38_suffix[16+t.val]! (rowWeight (leftGroupRow 38 ⟨16+t.val,by omega⟩)) := by decide +kernel
private theorem arc_v38_1 (t : Fin 16) : arcGood (leftGroupRow 38 ⟨16+t.val,by omega⟩) :=
  arc_sound _ _ (g38_raw1 t) (arc_pass38_1 t)
private theorem arc_pass38_2 : ∀ t : Fin 16, shortArcGood g38_suffix[32+t.val]! (rowWeight (leftGroupRow 38 ⟨32+t.val,by omega⟩)) := by decide +kernel
private theorem arc_v38_2 (t : Fin 16) : arcGood (leftGroupRow 38 ⟨32+t.val,by omega⟩) :=
  arc_sound _ _ (g38_raw2 t) (arc_pass38_2 t)
private theorem arc_pass38_3 : ∀ t : Fin 16, shortArcGood g38_suffix[48+t.val]! (rowWeight (leftGroupRow 38 ⟨48+t.val,by omega⟩)) := by decide +kernel
private theorem arc_v38_3 (t : Fin 16) : arcGood (leftGroupRow 38 ⟨48+t.val,by omega⟩) :=
  arc_sound _ _ (g38_raw3 t) (arc_pass38_3 t)
theorem arcGainBatch38 (t : Fin 64) : arcGood (leftGroupRow 38 t) := by
  let u : Fin 16 := ⟨t.val%16,Nat.mod_lt _ (by decide)⟩
  by_cases h0 : t.val<16
  · have e : (⟨0+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ arc_v38_0 u
  by_cases h1 : t.val<32
  · have e : (⟨16+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ arc_v38_1 u
  by_cases h2 : t.val<48
  · have e : (⟨32+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ arc_v38_2 u
  have e : (⟨48+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
  exact e ▸ arc_v38_3 u
open private g39_suffix g39_raw0 g39_raw1 g39_raw2 g39_raw3 from Round2qDataRows39
private theorem arc_pass39_0 : ∀ t : Fin 16, shortArcGood g39_suffix[0+t.val]! (rowWeight (leftGroupRow 39 ⟨0+t.val,by omega⟩)) := by decide +kernel
private theorem arc_v39_0 (t : Fin 16) : arcGood (leftGroupRow 39 ⟨0+t.val,by omega⟩) :=
  arc_sound _ _ (g39_raw0 t) (arc_pass39_0 t)
private theorem arc_pass39_1 : ∀ t : Fin 16, shortArcGood g39_suffix[16+t.val]! (rowWeight (leftGroupRow 39 ⟨16+t.val,by omega⟩)) := by decide +kernel
private theorem arc_v39_1 (t : Fin 16) : arcGood (leftGroupRow 39 ⟨16+t.val,by omega⟩) :=
  arc_sound _ _ (g39_raw1 t) (arc_pass39_1 t)
private theorem arc_pass39_2 : ∀ t : Fin 16, shortArcGood g39_suffix[32+t.val]! (rowWeight (leftGroupRow 39 ⟨32+t.val,by omega⟩)) := by decide +kernel
private theorem arc_v39_2 (t : Fin 16) : arcGood (leftGroupRow 39 ⟨32+t.val,by omega⟩) :=
  arc_sound _ _ (g39_raw2 t) (arc_pass39_2 t)
private theorem arc_pass39_3 : ∀ t : Fin 16, shortArcGood g39_suffix[48+t.val]! (rowWeight (leftGroupRow 39 ⟨48+t.val,by omega⟩)) := by decide +kernel
private theorem arc_v39_3 (t : Fin 16) : arcGood (leftGroupRow 39 ⟨48+t.val,by omega⟩) :=
  arc_sound _ _ (g39_raw3 t) (arc_pass39_3 t)
theorem arcGainBatch39 (t : Fin 64) : arcGood (leftGroupRow 39 t) := by
  let u : Fin 16 := ⟨t.val%16,Nat.mod_lt _ (by decide)⟩
  by_cases h0 : t.val<16
  · have e : (⟨0+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ arc_v39_0 u
  by_cases h1 : t.val<32
  · have e : (⟨16+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ arc_v39_1 u
  by_cases h2 : t.val<48
  · have e : (⟨32+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ arc_v39_2 u
  have e : (⟨48+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
  exact e ▸ arc_v39_3 u
open private g40_suffix g40_raw0 g40_raw1 g40_raw2 g40_raw3 from Round2qDataRows40
private theorem arc_pass40_0 : ∀ t : Fin 16, shortArcGood g40_suffix[0+t.val]! (rowWeight (leftGroupRow 40 ⟨0+t.val,by omega⟩)) := by decide +kernel
private theorem arc_v40_0 (t : Fin 16) : arcGood (leftGroupRow 40 ⟨0+t.val,by omega⟩) :=
  arc_sound _ _ (g40_raw0 t) (arc_pass40_0 t)
private theorem arc_pass40_1 : ∀ t : Fin 16, shortArcGood g40_suffix[16+t.val]! (rowWeight (leftGroupRow 40 ⟨16+t.val,by omega⟩)) := by decide +kernel
private theorem arc_v40_1 (t : Fin 16) : arcGood (leftGroupRow 40 ⟨16+t.val,by omega⟩) :=
  arc_sound _ _ (g40_raw1 t) (arc_pass40_1 t)
private theorem arc_pass40_2 : ∀ t : Fin 16, shortArcGood g40_suffix[32+t.val]! (rowWeight (leftGroupRow 40 ⟨32+t.val,by omega⟩)) := by decide +kernel
private theorem arc_v40_2 (t : Fin 16) : arcGood (leftGroupRow 40 ⟨32+t.val,by omega⟩) :=
  arc_sound _ _ (g40_raw2 t) (arc_pass40_2 t)
private theorem arc_pass40_3 : ∀ t : Fin 16, shortArcGood g40_suffix[48+t.val]! (rowWeight (leftGroupRow 40 ⟨48+t.val,by omega⟩)) := by decide +kernel
private theorem arc_v40_3 (t : Fin 16) : arcGood (leftGroupRow 40 ⟨48+t.val,by omega⟩) :=
  arc_sound _ _ (g40_raw3 t) (arc_pass40_3 t)
theorem arcGainBatch40 (t : Fin 64) : arcGood (leftGroupRow 40 t) := by
  let u : Fin 16 := ⟨t.val%16,Nat.mod_lt _ (by decide)⟩
  by_cases h0 : t.val<16
  · have e : (⟨0+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ arc_v40_0 u
  by_cases h1 : t.val<32
  · have e : (⟨16+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ arc_v40_1 u
  by_cases h2 : t.val<48
  · have e : (⟨32+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ arc_v40_2 u
  have e : (⟨48+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
  exact e ▸ arc_v40_3 u
open private g41_suffix g41_raw0 g41_raw1 g41_raw2 g41_raw3 from Round2qDataRows41
private theorem arc_pass41_0 : ∀ t : Fin 16, shortArcGood g41_suffix[0+t.val]! (rowWeight (leftGroupRow 41 ⟨0+t.val,by omega⟩)) := by decide +kernel
private theorem arc_v41_0 (t : Fin 16) : arcGood (leftGroupRow 41 ⟨0+t.val,by omega⟩) :=
  arc_sound _ _ (g41_raw0 t) (arc_pass41_0 t)
private theorem arc_pass41_1 : ∀ t : Fin 16, shortArcGood g41_suffix[16+t.val]! (rowWeight (leftGroupRow 41 ⟨16+t.val,by omega⟩)) := by decide +kernel
private theorem arc_v41_1 (t : Fin 16) : arcGood (leftGroupRow 41 ⟨16+t.val,by omega⟩) :=
  arc_sound _ _ (g41_raw1 t) (arc_pass41_1 t)
private theorem arc_pass41_2 : ∀ t : Fin 16, shortArcGood g41_suffix[32+t.val]! (rowWeight (leftGroupRow 41 ⟨32+t.val,by omega⟩)) := by decide +kernel
private theorem arc_v41_2 (t : Fin 16) : arcGood (leftGroupRow 41 ⟨32+t.val,by omega⟩) :=
  arc_sound _ _ (g41_raw2 t) (arc_pass41_2 t)
private theorem arc_pass41_3 : ∀ t : Fin 16, shortArcGood g41_suffix[48+t.val]! (rowWeight (leftGroupRow 41 ⟨48+t.val,by omega⟩)) := by decide +kernel
private theorem arc_v41_3 (t : Fin 16) : arcGood (leftGroupRow 41 ⟨48+t.val,by omega⟩) :=
  arc_sound _ _ (g41_raw3 t) (arc_pass41_3 t)
theorem arcGainBatch41 (t : Fin 64) : arcGood (leftGroupRow 41 t) := by
  let u : Fin 16 := ⟨t.val%16,Nat.mod_lt _ (by decide)⟩
  by_cases h0 : t.val<16
  · have e : (⟨0+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ arc_v41_0 u
  by_cases h1 : t.val<32
  · have e : (⟨16+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ arc_v41_1 u
  by_cases h2 : t.val<48
  · have e : (⟨32+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ arc_v41_2 u
  have e : (⟨48+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
  exact e ▸ arc_v41_3 u
end HopfSpec.MixedReport.LastRow
