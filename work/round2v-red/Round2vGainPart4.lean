import Round2vGain
import Round2qDataRows28
import Round2qDataRows29
import Round2qDataRows30
import Round2qDataRows31
import Round2qDataRows32
import Round2qDataRows33
import Round2qDataRows34
namespace HopfSpec.MixedReport.LastRow
open FrozenMatching LeftArc.WeightedBatch FourGain
set_option maxHeartbeats 0
set_option maxRecDepth 10000
open private g28_suffix g28_raw0 g28_raw1 g28_raw2 g28_raw3 from Round2qDataRows28
private theorem pass28_0 : ∀ t : Fin 16, shortGain g28_suffix[0+t.val]! (rowWeight (leftGroupRow 28 ⟨0+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v28_0 (t : Fin 16) : gainQ (leftGroupRow 28 ⟨0+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g28_raw0 t)).trans_le (pass28_0 t)
private theorem pass28_1 : ∀ t : Fin 16, shortGain g28_suffix[16+t.val]! (rowWeight (leftGroupRow 28 ⟨16+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v28_1 (t : Fin 16) : gainQ (leftGroupRow 28 ⟨16+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g28_raw1 t)).trans_le (pass28_1 t)
private theorem pass28_2 : ∀ t : Fin 16, shortGain g28_suffix[32+t.val]! (rowWeight (leftGroupRow 28 ⟨32+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v28_2 (t : Fin 16) : gainQ (leftGroupRow 28 ⟨32+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g28_raw2 t)).trans_le (pass28_2 t)
private theorem pass28_3 : ∀ t : Fin 16, shortGain g28_suffix[48+t.val]! (rowWeight (leftGroupRow 28 ⟨48+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v28_3 (t : Fin 16) : gainQ (leftGroupRow 28 ⟨48+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g28_raw3 t)).trans_le (pass28_3 t)
theorem gainBatch28 (t : Fin 64) : gainQ (leftGroupRow 28 t) ≤ 2631754 := by
  let u : Fin 16 := ⟨t.val%16,Nat.mod_lt _ (by decide)⟩
  by_cases h0 : t.val<16
  · have e : (⟨0+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ v28_0 u
  by_cases h1 : t.val<32
  · have e : (⟨16+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ v28_1 u
  by_cases h2 : t.val<48
  · have e : (⟨32+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ v28_2 u
  have e : (⟨48+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
  exact e ▸ v28_3 u
open private g29_suffix g29_raw0 g29_raw1 g29_raw2 g29_raw3 from Round2qDataRows29
private theorem pass29_0 : ∀ t : Fin 16, shortGain g29_suffix[0+t.val]! (rowWeight (leftGroupRow 29 ⟨0+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v29_0 (t : Fin 16) : gainQ (leftGroupRow 29 ⟨0+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g29_raw0 t)).trans_le (pass29_0 t)
private theorem pass29_1 : ∀ t : Fin 16, shortGain g29_suffix[16+t.val]! (rowWeight (leftGroupRow 29 ⟨16+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v29_1 (t : Fin 16) : gainQ (leftGroupRow 29 ⟨16+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g29_raw1 t)).trans_le (pass29_1 t)
private theorem pass29_2 : ∀ t : Fin 16, shortGain g29_suffix[32+t.val]! (rowWeight (leftGroupRow 29 ⟨32+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v29_2 (t : Fin 16) : gainQ (leftGroupRow 29 ⟨32+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g29_raw2 t)).trans_le (pass29_2 t)
private theorem pass29_3 : ∀ t : Fin 16, shortGain g29_suffix[48+t.val]! (rowWeight (leftGroupRow 29 ⟨48+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v29_3 (t : Fin 16) : gainQ (leftGroupRow 29 ⟨48+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g29_raw3 t)).trans_le (pass29_3 t)
theorem gainBatch29 (t : Fin 64) : gainQ (leftGroupRow 29 t) ≤ 2631754 := by
  let u : Fin 16 := ⟨t.val%16,Nat.mod_lt _ (by decide)⟩
  by_cases h0 : t.val<16
  · have e : (⟨0+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ v29_0 u
  by_cases h1 : t.val<32
  · have e : (⟨16+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ v29_1 u
  by_cases h2 : t.val<48
  · have e : (⟨32+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ v29_2 u
  have e : (⟨48+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
  exact e ▸ v29_3 u
open private g30_suffix g30_raw0 g30_raw1 g30_raw2 g30_raw3 from Round2qDataRows30
private theorem pass30_0 : ∀ t : Fin 16, shortGain g30_suffix[0+t.val]! (rowWeight (leftGroupRow 30 ⟨0+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v30_0 (t : Fin 16) : gainQ (leftGroupRow 30 ⟨0+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g30_raw0 t)).trans_le (pass30_0 t)
private theorem pass30_1 : ∀ t : Fin 16, shortGain g30_suffix[16+t.val]! (rowWeight (leftGroupRow 30 ⟨16+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v30_1 (t : Fin 16) : gainQ (leftGroupRow 30 ⟨16+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g30_raw1 t)).trans_le (pass30_1 t)
private theorem pass30_2 : ∀ t : Fin 16, shortGain g30_suffix[32+t.val]! (rowWeight (leftGroupRow 30 ⟨32+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v30_2 (t : Fin 16) : gainQ (leftGroupRow 30 ⟨32+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g30_raw2 t)).trans_le (pass30_2 t)
private theorem pass30_3 : ∀ t : Fin 16, shortGain g30_suffix[48+t.val]! (rowWeight (leftGroupRow 30 ⟨48+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v30_3 (t : Fin 16) : gainQ (leftGroupRow 30 ⟨48+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g30_raw3 t)).trans_le (pass30_3 t)
theorem gainBatch30 (t : Fin 64) : gainQ (leftGroupRow 30 t) ≤ 2631754 := by
  let u : Fin 16 := ⟨t.val%16,Nat.mod_lt _ (by decide)⟩
  by_cases h0 : t.val<16
  · have e : (⟨0+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ v30_0 u
  by_cases h1 : t.val<32
  · have e : (⟨16+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ v30_1 u
  by_cases h2 : t.val<48
  · have e : (⟨32+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ v30_2 u
  have e : (⟨48+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
  exact e ▸ v30_3 u
open private g31_suffix g31_raw0 g31_raw1 g31_raw2 g31_raw3 from Round2qDataRows31
private theorem pass31_0 : ∀ t : Fin 16, shortGain g31_suffix[0+t.val]! (rowWeight (leftGroupRow 31 ⟨0+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v31_0 (t : Fin 16) : gainQ (leftGroupRow 31 ⟨0+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g31_raw0 t)).trans_le (pass31_0 t)
private theorem pass31_1 : ∀ t : Fin 16, shortGain g31_suffix[16+t.val]! (rowWeight (leftGroupRow 31 ⟨16+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v31_1 (t : Fin 16) : gainQ (leftGroupRow 31 ⟨16+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g31_raw1 t)).trans_le (pass31_1 t)
private theorem pass31_2 : ∀ t : Fin 16, shortGain g31_suffix[32+t.val]! (rowWeight (leftGroupRow 31 ⟨32+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v31_2 (t : Fin 16) : gainQ (leftGroupRow 31 ⟨32+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g31_raw2 t)).trans_le (pass31_2 t)
private theorem pass31_3 : ∀ t : Fin 16, shortGain g31_suffix[48+t.val]! (rowWeight (leftGroupRow 31 ⟨48+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v31_3 (t : Fin 16) : gainQ (leftGroupRow 31 ⟨48+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g31_raw3 t)).trans_le (pass31_3 t)
theorem gainBatch31 (t : Fin 64) : gainQ (leftGroupRow 31 t) ≤ 2631754 := by
  let u : Fin 16 := ⟨t.val%16,Nat.mod_lt _ (by decide)⟩
  by_cases h0 : t.val<16
  · have e : (⟨0+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ v31_0 u
  by_cases h1 : t.val<32
  · have e : (⟨16+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ v31_1 u
  by_cases h2 : t.val<48
  · have e : (⟨32+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ v31_2 u
  have e : (⟨48+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
  exact e ▸ v31_3 u
open private g32_suffix g32_raw0 g32_raw1 g32_raw2 g32_raw3 from Round2qDataRows32
private theorem pass32_0 : ∀ t : Fin 16, shortGain g32_suffix[0+t.val]! (rowWeight (leftGroupRow 32 ⟨0+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v32_0 (t : Fin 16) : gainQ (leftGroupRow 32 ⟨0+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g32_raw0 t)).trans_le (pass32_0 t)
private theorem pass32_1 : ∀ t : Fin 16, shortGain g32_suffix[16+t.val]! (rowWeight (leftGroupRow 32 ⟨16+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v32_1 (t : Fin 16) : gainQ (leftGroupRow 32 ⟨16+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g32_raw1 t)).trans_le (pass32_1 t)
private theorem pass32_2 : ∀ t : Fin 16, shortGain g32_suffix[32+t.val]! (rowWeight (leftGroupRow 32 ⟨32+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v32_2 (t : Fin 16) : gainQ (leftGroupRow 32 ⟨32+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g32_raw2 t)).trans_le (pass32_2 t)
private theorem pass32_3 : ∀ t : Fin 16, shortGain g32_suffix[48+t.val]! (rowWeight (leftGroupRow 32 ⟨48+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v32_3 (t : Fin 16) : gainQ (leftGroupRow 32 ⟨48+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g32_raw3 t)).trans_le (pass32_3 t)
theorem gainBatch32 (t : Fin 64) : gainQ (leftGroupRow 32 t) ≤ 2631754 := by
  let u : Fin 16 := ⟨t.val%16,Nat.mod_lt _ (by decide)⟩
  by_cases h0 : t.val<16
  · have e : (⟨0+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ v32_0 u
  by_cases h1 : t.val<32
  · have e : (⟨16+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ v32_1 u
  by_cases h2 : t.val<48
  · have e : (⟨32+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ v32_2 u
  have e : (⟨48+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
  exact e ▸ v32_3 u
open private g33_suffix g33_raw0 g33_raw1 g33_raw2 g33_raw3 from Round2qDataRows33
private theorem pass33_0 : ∀ t : Fin 16, shortGain g33_suffix[0+t.val]! (rowWeight (leftGroupRow 33 ⟨0+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v33_0 (t : Fin 16) : gainQ (leftGroupRow 33 ⟨0+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g33_raw0 t)).trans_le (pass33_0 t)
private theorem pass33_1 : ∀ t : Fin 16, shortGain g33_suffix[16+t.val]! (rowWeight (leftGroupRow 33 ⟨16+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v33_1 (t : Fin 16) : gainQ (leftGroupRow 33 ⟨16+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g33_raw1 t)).trans_le (pass33_1 t)
private theorem pass33_2 : ∀ t : Fin 16, shortGain g33_suffix[32+t.val]! (rowWeight (leftGroupRow 33 ⟨32+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v33_2 (t : Fin 16) : gainQ (leftGroupRow 33 ⟨32+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g33_raw2 t)).trans_le (pass33_2 t)
private theorem pass33_3 : ∀ t : Fin 16, shortGain g33_suffix[48+t.val]! (rowWeight (leftGroupRow 33 ⟨48+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v33_3 (t : Fin 16) : gainQ (leftGroupRow 33 ⟨48+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g33_raw3 t)).trans_le (pass33_3 t)
theorem gainBatch33 (t : Fin 64) : gainQ (leftGroupRow 33 t) ≤ 2631754 := by
  let u : Fin 16 := ⟨t.val%16,Nat.mod_lt _ (by decide)⟩
  by_cases h0 : t.val<16
  · have e : (⟨0+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ v33_0 u
  by_cases h1 : t.val<32
  · have e : (⟨16+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ v33_1 u
  by_cases h2 : t.val<48
  · have e : (⟨32+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ v33_2 u
  have e : (⟨48+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
  exact e ▸ v33_3 u
open private g34_suffix g34_raw0 g34_raw1 g34_raw2 g34_raw3 from Round2qDataRows34
private theorem pass34_0 : ∀ t : Fin 16, shortGain g34_suffix[0+t.val]! (rowWeight (leftGroupRow 34 ⟨0+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v34_0 (t : Fin 16) : gainQ (leftGroupRow 34 ⟨0+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g34_raw0 t)).trans_le (pass34_0 t)
private theorem pass34_1 : ∀ t : Fin 16, shortGain g34_suffix[16+t.val]! (rowWeight (leftGroupRow 34 ⟨16+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v34_1 (t : Fin 16) : gainQ (leftGroupRow 34 ⟨16+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g34_raw1 t)).trans_le (pass34_1 t)
private theorem pass34_2 : ∀ t : Fin 16, shortGain g34_suffix[32+t.val]! (rowWeight (leftGroupRow 34 ⟨32+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v34_2 (t : Fin 16) : gainQ (leftGroupRow 34 ⟨32+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g34_raw2 t)).trans_le (pass34_2 t)
private theorem pass34_3 : ∀ t : Fin 16, shortGain g34_suffix[48+t.val]! (rowWeight (leftGroupRow 34 ⟨48+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v34_3 (t : Fin 16) : gainQ (leftGroupRow 34 ⟨48+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g34_raw3 t)).trans_le (pass34_3 t)
theorem gainBatch34 (t : Fin 64) : gainQ (leftGroupRow 34 t) ≤ 2631754 := by
  let u : Fin 16 := ⟨t.val%16,Nat.mod_lt _ (by decide)⟩
  by_cases h0 : t.val<16
  · have e : (⟨0+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ v34_0 u
  by_cases h1 : t.val<32
  · have e : (⟨16+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ v34_1 u
  by_cases h2 : t.val<48
  · have e : (⟨32+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ v34_2 u
  have e : (⟨48+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
  exact e ▸ v34_3 u
end HopfSpec.MixedReport.LastRow
