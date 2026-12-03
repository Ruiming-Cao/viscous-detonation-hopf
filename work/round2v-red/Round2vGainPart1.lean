import Round2vGain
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
private theorem pass7_0 : ∀ t : Fin 16, shortGain g07_suffix[0+t.val]! (rowWeight (leftGroupRow 7 ⟨0+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v7_0 (t : Fin 16) : gainQ (leftGroupRow 7 ⟨0+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g07_raw0 t)).trans_le (pass7_0 t)
private theorem pass7_1 : ∀ t : Fin 16, shortGain g07_suffix[16+t.val]! (rowWeight (leftGroupRow 7 ⟨16+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v7_1 (t : Fin 16) : gainQ (leftGroupRow 7 ⟨16+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g07_raw1 t)).trans_le (pass7_1 t)
private theorem pass7_2 : ∀ t : Fin 16, shortGain g07_suffix[32+t.val]! (rowWeight (leftGroupRow 7 ⟨32+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v7_2 (t : Fin 16) : gainQ (leftGroupRow 7 ⟨32+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g07_raw2 t)).trans_le (pass7_2 t)
private theorem pass7_3 : ∀ t : Fin 16, shortGain g07_suffix[48+t.val]! (rowWeight (leftGroupRow 7 ⟨48+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v7_3 (t : Fin 16) : gainQ (leftGroupRow 7 ⟨48+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g07_raw3 t)).trans_le (pass7_3 t)
theorem gainBatch07 (t : Fin 64) : gainQ (leftGroupRow 7 t) ≤ 2631754 := by
  let u : Fin 16 := ⟨t.val%16,Nat.mod_lt _ (by decide)⟩
  by_cases h0 : t.val<16
  · have e : (⟨0+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ v7_0 u
  by_cases h1 : t.val<32
  · have e : (⟨16+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ v7_1 u
  by_cases h2 : t.val<48
  · have e : (⟨32+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ v7_2 u
  have e : (⟨48+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
  exact e ▸ v7_3 u
open private g08_suffix g08_raw0 g08_raw1 g08_raw2 g08_raw3 from Round2qDataRows08
private theorem pass8_0 : ∀ t : Fin 16, shortGain g08_suffix[0+t.val]! (rowWeight (leftGroupRow 8 ⟨0+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v8_0 (t : Fin 16) : gainQ (leftGroupRow 8 ⟨0+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g08_raw0 t)).trans_le (pass8_0 t)
private theorem pass8_1 : ∀ t : Fin 16, shortGain g08_suffix[16+t.val]! (rowWeight (leftGroupRow 8 ⟨16+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v8_1 (t : Fin 16) : gainQ (leftGroupRow 8 ⟨16+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g08_raw1 t)).trans_le (pass8_1 t)
private theorem pass8_2 : ∀ t : Fin 16, shortGain g08_suffix[32+t.val]! (rowWeight (leftGroupRow 8 ⟨32+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v8_2 (t : Fin 16) : gainQ (leftGroupRow 8 ⟨32+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g08_raw2 t)).trans_le (pass8_2 t)
private theorem pass8_3 : ∀ t : Fin 16, shortGain g08_suffix[48+t.val]! (rowWeight (leftGroupRow 8 ⟨48+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v8_3 (t : Fin 16) : gainQ (leftGroupRow 8 ⟨48+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g08_raw3 t)).trans_le (pass8_3 t)
theorem gainBatch08 (t : Fin 64) : gainQ (leftGroupRow 8 t) ≤ 2631754 := by
  let u : Fin 16 := ⟨t.val%16,Nat.mod_lt _ (by decide)⟩
  by_cases h0 : t.val<16
  · have e : (⟨0+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ v8_0 u
  by_cases h1 : t.val<32
  · have e : (⟨16+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ v8_1 u
  by_cases h2 : t.val<48
  · have e : (⟨32+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ v8_2 u
  have e : (⟨48+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
  exact e ▸ v8_3 u
open private g09_suffix g09_raw0 g09_raw1 g09_raw2 g09_raw3 from Round2qDataRows09
private theorem pass9_0 : ∀ t : Fin 16, shortGain g09_suffix[0+t.val]! (rowWeight (leftGroupRow 9 ⟨0+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v9_0 (t : Fin 16) : gainQ (leftGroupRow 9 ⟨0+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g09_raw0 t)).trans_le (pass9_0 t)
private theorem pass9_1 : ∀ t : Fin 16, shortGain g09_suffix[16+t.val]! (rowWeight (leftGroupRow 9 ⟨16+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v9_1 (t : Fin 16) : gainQ (leftGroupRow 9 ⟨16+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g09_raw1 t)).trans_le (pass9_1 t)
private theorem pass9_2 : ∀ t : Fin 16, shortGain g09_suffix[32+t.val]! (rowWeight (leftGroupRow 9 ⟨32+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v9_2 (t : Fin 16) : gainQ (leftGroupRow 9 ⟨32+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g09_raw2 t)).trans_le (pass9_2 t)
private theorem pass9_3 : ∀ t : Fin 16, shortGain g09_suffix[48+t.val]! (rowWeight (leftGroupRow 9 ⟨48+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v9_3 (t : Fin 16) : gainQ (leftGroupRow 9 ⟨48+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g09_raw3 t)).trans_le (pass9_3 t)
theorem gainBatch09 (t : Fin 64) : gainQ (leftGroupRow 9 t) ≤ 2631754 := by
  let u : Fin 16 := ⟨t.val%16,Nat.mod_lt _ (by decide)⟩
  by_cases h0 : t.val<16
  · have e : (⟨0+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ v9_0 u
  by_cases h1 : t.val<32
  · have e : (⟨16+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ v9_1 u
  by_cases h2 : t.val<48
  · have e : (⟨32+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ v9_2 u
  have e : (⟨48+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
  exact e ▸ v9_3 u
open private g10_suffix g10_raw0 g10_raw1 g10_raw2 g10_raw3 from Round2qDataRows10
private theorem pass10_0 : ∀ t : Fin 16, shortGain g10_suffix[0+t.val]! (rowWeight (leftGroupRow 10 ⟨0+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v10_0 (t : Fin 16) : gainQ (leftGroupRow 10 ⟨0+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g10_raw0 t)).trans_le (pass10_0 t)
private theorem pass10_1 : ∀ t : Fin 16, shortGain g10_suffix[16+t.val]! (rowWeight (leftGroupRow 10 ⟨16+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v10_1 (t : Fin 16) : gainQ (leftGroupRow 10 ⟨16+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g10_raw1 t)).trans_le (pass10_1 t)
private theorem pass10_2 : ∀ t : Fin 16, shortGain g10_suffix[32+t.val]! (rowWeight (leftGroupRow 10 ⟨32+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v10_2 (t : Fin 16) : gainQ (leftGroupRow 10 ⟨32+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g10_raw2 t)).trans_le (pass10_2 t)
private theorem pass10_3 : ∀ t : Fin 16, shortGain g10_suffix[48+t.val]! (rowWeight (leftGroupRow 10 ⟨48+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v10_3 (t : Fin 16) : gainQ (leftGroupRow 10 ⟨48+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g10_raw3 t)).trans_le (pass10_3 t)
theorem gainBatch10 (t : Fin 64) : gainQ (leftGroupRow 10 t) ≤ 2631754 := by
  let u : Fin 16 := ⟨t.val%16,Nat.mod_lt _ (by decide)⟩
  by_cases h0 : t.val<16
  · have e : (⟨0+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ v10_0 u
  by_cases h1 : t.val<32
  · have e : (⟨16+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ v10_1 u
  by_cases h2 : t.val<48
  · have e : (⟨32+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ v10_2 u
  have e : (⟨48+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
  exact e ▸ v10_3 u
open private g11_suffix g11_raw0 g11_raw1 g11_raw2 g11_raw3 from Round2qDataRows11
private theorem pass11_0 : ∀ t : Fin 16, shortGain g11_suffix[0+t.val]! (rowWeight (leftGroupRow 11 ⟨0+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v11_0 (t : Fin 16) : gainQ (leftGroupRow 11 ⟨0+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g11_raw0 t)).trans_le (pass11_0 t)
private theorem pass11_1 : ∀ t : Fin 16, shortGain g11_suffix[16+t.val]! (rowWeight (leftGroupRow 11 ⟨16+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v11_1 (t : Fin 16) : gainQ (leftGroupRow 11 ⟨16+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g11_raw1 t)).trans_le (pass11_1 t)
private theorem pass11_2 : ∀ t : Fin 16, shortGain g11_suffix[32+t.val]! (rowWeight (leftGroupRow 11 ⟨32+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v11_2 (t : Fin 16) : gainQ (leftGroupRow 11 ⟨32+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g11_raw2 t)).trans_le (pass11_2 t)
private theorem pass11_3 : ∀ t : Fin 16, shortGain g11_suffix[48+t.val]! (rowWeight (leftGroupRow 11 ⟨48+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v11_3 (t : Fin 16) : gainQ (leftGroupRow 11 ⟨48+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g11_raw3 t)).trans_le (pass11_3 t)
theorem gainBatch11 (t : Fin 64) : gainQ (leftGroupRow 11 t) ≤ 2631754 := by
  let u : Fin 16 := ⟨t.val%16,Nat.mod_lt _ (by decide)⟩
  by_cases h0 : t.val<16
  · have e : (⟨0+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ v11_0 u
  by_cases h1 : t.val<32
  · have e : (⟨16+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ v11_1 u
  by_cases h2 : t.val<48
  · have e : (⟨32+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ v11_2 u
  have e : (⟨48+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
  exact e ▸ v11_3 u
open private g12_suffix g12_raw0 g12_raw1 g12_raw2 g12_raw3 from Round2qDataRows12
private theorem pass12_0 : ∀ t : Fin 16, shortGain g12_suffix[0+t.val]! (rowWeight (leftGroupRow 12 ⟨0+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v12_0 (t : Fin 16) : gainQ (leftGroupRow 12 ⟨0+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g12_raw0 t)).trans_le (pass12_0 t)
private theorem pass12_1 : ∀ t : Fin 16, shortGain g12_suffix[16+t.val]! (rowWeight (leftGroupRow 12 ⟨16+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v12_1 (t : Fin 16) : gainQ (leftGroupRow 12 ⟨16+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g12_raw1 t)).trans_le (pass12_1 t)
private theorem pass12_2 : ∀ t : Fin 16, shortGain g12_suffix[32+t.val]! (rowWeight (leftGroupRow 12 ⟨32+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v12_2 (t : Fin 16) : gainQ (leftGroupRow 12 ⟨32+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g12_raw2 t)).trans_le (pass12_2 t)
private theorem pass12_3 : ∀ t : Fin 16, shortGain g12_suffix[48+t.val]! (rowWeight (leftGroupRow 12 ⟨48+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v12_3 (t : Fin 16) : gainQ (leftGroupRow 12 ⟨48+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g12_raw3 t)).trans_le (pass12_3 t)
theorem gainBatch12 (t : Fin 64) : gainQ (leftGroupRow 12 t) ≤ 2631754 := by
  let u : Fin 16 := ⟨t.val%16,Nat.mod_lt _ (by decide)⟩
  by_cases h0 : t.val<16
  · have e : (⟨0+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ v12_0 u
  by_cases h1 : t.val<32
  · have e : (⟨16+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ v12_1 u
  by_cases h2 : t.val<48
  · have e : (⟨32+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ v12_2 u
  have e : (⟨48+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
  exact e ▸ v12_3 u
open private g13_suffix g13_raw0 g13_raw1 g13_raw2 g13_raw3 from Round2qDataRows13
private theorem pass13_0 : ∀ t : Fin 16, shortGain g13_suffix[0+t.val]! (rowWeight (leftGroupRow 13 ⟨0+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v13_0 (t : Fin 16) : gainQ (leftGroupRow 13 ⟨0+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g13_raw0 t)).trans_le (pass13_0 t)
private theorem pass13_1 : ∀ t : Fin 16, shortGain g13_suffix[16+t.val]! (rowWeight (leftGroupRow 13 ⟨16+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v13_1 (t : Fin 16) : gainQ (leftGroupRow 13 ⟨16+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g13_raw1 t)).trans_le (pass13_1 t)
private theorem pass13_2 : ∀ t : Fin 16, shortGain g13_suffix[32+t.val]! (rowWeight (leftGroupRow 13 ⟨32+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v13_2 (t : Fin 16) : gainQ (leftGroupRow 13 ⟨32+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g13_raw2 t)).trans_le (pass13_2 t)
private theorem pass13_3 : ∀ t : Fin 16, shortGain g13_suffix[48+t.val]! (rowWeight (leftGroupRow 13 ⟨48+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v13_3 (t : Fin 16) : gainQ (leftGroupRow 13 ⟨48+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g13_raw3 t)).trans_le (pass13_3 t)
theorem gainBatch13 (t : Fin 64) : gainQ (leftGroupRow 13 t) ≤ 2631754 := by
  let u : Fin 16 := ⟨t.val%16,Nat.mod_lt _ (by decide)⟩
  by_cases h0 : t.val<16
  · have e : (⟨0+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ v13_0 u
  by_cases h1 : t.val<32
  · have e : (⟨16+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ v13_1 u
  by_cases h2 : t.val<48
  · have e : (⟨32+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ v13_2 u
  have e : (⟨48+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
  exact e ▸ v13_3 u
end HopfSpec.MixedReport.LastRow
