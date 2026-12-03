import Round2vGain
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
private theorem pass21_0 : ∀ t : Fin 16, shortGain g21_suffix[0+t.val]! (rowWeight (leftGroupRow 21 ⟨0+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v21_0 (t : Fin 16) : gainQ (leftGroupRow 21 ⟨0+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g21_raw0 t)).trans_le (pass21_0 t)
private theorem pass21_1 : ∀ t : Fin 16, shortGain g21_suffix[16+t.val]! (rowWeight (leftGroupRow 21 ⟨16+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v21_1 (t : Fin 16) : gainQ (leftGroupRow 21 ⟨16+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g21_raw1 t)).trans_le (pass21_1 t)
private theorem pass21_2 : ∀ t : Fin 16, shortGain g21_suffix[32+t.val]! (rowWeight (leftGroupRow 21 ⟨32+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v21_2 (t : Fin 16) : gainQ (leftGroupRow 21 ⟨32+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g21_raw2 t)).trans_le (pass21_2 t)
private theorem pass21_3 : ∀ t : Fin 16, shortGain g21_suffix[48+t.val]! (rowWeight (leftGroupRow 21 ⟨48+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v21_3 (t : Fin 16) : gainQ (leftGroupRow 21 ⟨48+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g21_raw3 t)).trans_le (pass21_3 t)
theorem gainBatch21 (t : Fin 64) : gainQ (leftGroupRow 21 t) ≤ 2631754 := by
  let u : Fin 16 := ⟨t.val%16,Nat.mod_lt _ (by decide)⟩
  by_cases h0 : t.val<16
  · have e : (⟨0+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ v21_0 u
  by_cases h1 : t.val<32
  · have e : (⟨16+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ v21_1 u
  by_cases h2 : t.val<48
  · have e : (⟨32+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ v21_2 u
  have e : (⟨48+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
  exact e ▸ v21_3 u
open private g22_suffix g22_raw0 g22_raw1 g22_raw2 g22_raw3 from Round2qDataRows22
private theorem pass22_0 : ∀ t : Fin 16, shortGain g22_suffix[0+t.val]! (rowWeight (leftGroupRow 22 ⟨0+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v22_0 (t : Fin 16) : gainQ (leftGroupRow 22 ⟨0+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g22_raw0 t)).trans_le (pass22_0 t)
private theorem pass22_1 : ∀ t : Fin 16, shortGain g22_suffix[16+t.val]! (rowWeight (leftGroupRow 22 ⟨16+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v22_1 (t : Fin 16) : gainQ (leftGroupRow 22 ⟨16+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g22_raw1 t)).trans_le (pass22_1 t)
private theorem pass22_2 : ∀ t : Fin 16, shortGain g22_suffix[32+t.val]! (rowWeight (leftGroupRow 22 ⟨32+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v22_2 (t : Fin 16) : gainQ (leftGroupRow 22 ⟨32+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g22_raw2 t)).trans_le (pass22_2 t)
private theorem pass22_3 : ∀ t : Fin 16, shortGain g22_suffix[48+t.val]! (rowWeight (leftGroupRow 22 ⟨48+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v22_3 (t : Fin 16) : gainQ (leftGroupRow 22 ⟨48+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g22_raw3 t)).trans_le (pass22_3 t)
theorem gainBatch22 (t : Fin 64) : gainQ (leftGroupRow 22 t) ≤ 2631754 := by
  let u : Fin 16 := ⟨t.val%16,Nat.mod_lt _ (by decide)⟩
  by_cases h0 : t.val<16
  · have e : (⟨0+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ v22_0 u
  by_cases h1 : t.val<32
  · have e : (⟨16+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ v22_1 u
  by_cases h2 : t.val<48
  · have e : (⟨32+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ v22_2 u
  have e : (⟨48+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
  exact e ▸ v22_3 u
open private g23_suffix g23_raw0 g23_raw1 g23_raw2 g23_raw3 from Round2qDataRows23
private theorem pass23_0 : ∀ t : Fin 16, shortGain g23_suffix[0+t.val]! (rowWeight (leftGroupRow 23 ⟨0+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v23_0 (t : Fin 16) : gainQ (leftGroupRow 23 ⟨0+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g23_raw0 t)).trans_le (pass23_0 t)
private theorem pass23_1 : ∀ t : Fin 16, shortGain g23_suffix[16+t.val]! (rowWeight (leftGroupRow 23 ⟨16+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v23_1 (t : Fin 16) : gainQ (leftGroupRow 23 ⟨16+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g23_raw1 t)).trans_le (pass23_1 t)
private theorem pass23_2 : ∀ t : Fin 16, shortGain g23_suffix[32+t.val]! (rowWeight (leftGroupRow 23 ⟨32+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v23_2 (t : Fin 16) : gainQ (leftGroupRow 23 ⟨32+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g23_raw2 t)).trans_le (pass23_2 t)
private theorem pass23_3 : ∀ t : Fin 16, shortGain g23_suffix[48+t.val]! (rowWeight (leftGroupRow 23 ⟨48+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v23_3 (t : Fin 16) : gainQ (leftGroupRow 23 ⟨48+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g23_raw3 t)).trans_le (pass23_3 t)
theorem gainBatch23 (t : Fin 64) : gainQ (leftGroupRow 23 t) ≤ 2631754 := by
  let u : Fin 16 := ⟨t.val%16,Nat.mod_lt _ (by decide)⟩
  by_cases h0 : t.val<16
  · have e : (⟨0+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ v23_0 u
  by_cases h1 : t.val<32
  · have e : (⟨16+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ v23_1 u
  by_cases h2 : t.val<48
  · have e : (⟨32+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ v23_2 u
  have e : (⟨48+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
  exact e ▸ v23_3 u
open private g24_suffix g24_raw0 g24_raw1 g24_raw2 g24_raw3 from Round2qDataRows24
private theorem pass24_0 : ∀ t : Fin 16, shortGain g24_suffix[0+t.val]! (rowWeight (leftGroupRow 24 ⟨0+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v24_0 (t : Fin 16) : gainQ (leftGroupRow 24 ⟨0+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g24_raw0 t)).trans_le (pass24_0 t)
private theorem pass24_1 : ∀ t : Fin 16, shortGain g24_suffix[16+t.val]! (rowWeight (leftGroupRow 24 ⟨16+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v24_1 (t : Fin 16) : gainQ (leftGroupRow 24 ⟨16+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g24_raw1 t)).trans_le (pass24_1 t)
private theorem pass24_2 : ∀ t : Fin 16, shortGain g24_suffix[32+t.val]! (rowWeight (leftGroupRow 24 ⟨32+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v24_2 (t : Fin 16) : gainQ (leftGroupRow 24 ⟨32+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g24_raw2 t)).trans_le (pass24_2 t)
private theorem pass24_3 : ∀ t : Fin 16, shortGain g24_suffix[48+t.val]! (rowWeight (leftGroupRow 24 ⟨48+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v24_3 (t : Fin 16) : gainQ (leftGroupRow 24 ⟨48+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g24_raw3 t)).trans_le (pass24_3 t)
theorem gainBatch24 (t : Fin 64) : gainQ (leftGroupRow 24 t) ≤ 2631754 := by
  let u : Fin 16 := ⟨t.val%16,Nat.mod_lt _ (by decide)⟩
  by_cases h0 : t.val<16
  · have e : (⟨0+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ v24_0 u
  by_cases h1 : t.val<32
  · have e : (⟨16+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ v24_1 u
  by_cases h2 : t.val<48
  · have e : (⟨32+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ v24_2 u
  have e : (⟨48+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
  exact e ▸ v24_3 u
open private g25_suffix g25_raw0 g25_raw1 g25_raw2 g25_raw3 from Round2qDataRows25
private theorem pass25_0 : ∀ t : Fin 16, shortGain g25_suffix[0+t.val]! (rowWeight (leftGroupRow 25 ⟨0+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v25_0 (t : Fin 16) : gainQ (leftGroupRow 25 ⟨0+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g25_raw0 t)).trans_le (pass25_0 t)
private theorem pass25_1 : ∀ t : Fin 16, shortGain g25_suffix[16+t.val]! (rowWeight (leftGroupRow 25 ⟨16+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v25_1 (t : Fin 16) : gainQ (leftGroupRow 25 ⟨16+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g25_raw1 t)).trans_le (pass25_1 t)
private theorem pass25_2 : ∀ t : Fin 16, shortGain g25_suffix[32+t.val]! (rowWeight (leftGroupRow 25 ⟨32+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v25_2 (t : Fin 16) : gainQ (leftGroupRow 25 ⟨32+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g25_raw2 t)).trans_le (pass25_2 t)
private theorem pass25_3 : ∀ t : Fin 16, shortGain g25_suffix[48+t.val]! (rowWeight (leftGroupRow 25 ⟨48+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v25_3 (t : Fin 16) : gainQ (leftGroupRow 25 ⟨48+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g25_raw3 t)).trans_le (pass25_3 t)
theorem gainBatch25 (t : Fin 64) : gainQ (leftGroupRow 25 t) ≤ 2631754 := by
  let u : Fin 16 := ⟨t.val%16,Nat.mod_lt _ (by decide)⟩
  by_cases h0 : t.val<16
  · have e : (⟨0+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ v25_0 u
  by_cases h1 : t.val<32
  · have e : (⟨16+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ v25_1 u
  by_cases h2 : t.val<48
  · have e : (⟨32+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ v25_2 u
  have e : (⟨48+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
  exact e ▸ v25_3 u
open private g26_suffix g26_raw0 g26_raw1 g26_raw2 g26_raw3 from Round2qDataRows26
private theorem pass26_0 : ∀ t : Fin 16, shortGain g26_suffix[0+t.val]! (rowWeight (leftGroupRow 26 ⟨0+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v26_0 (t : Fin 16) : gainQ (leftGroupRow 26 ⟨0+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g26_raw0 t)).trans_le (pass26_0 t)
private theorem pass26_1 : ∀ t : Fin 16, shortGain g26_suffix[16+t.val]! (rowWeight (leftGroupRow 26 ⟨16+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v26_1 (t : Fin 16) : gainQ (leftGroupRow 26 ⟨16+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g26_raw1 t)).trans_le (pass26_1 t)
private theorem pass26_2 : ∀ t : Fin 16, shortGain g26_suffix[32+t.val]! (rowWeight (leftGroupRow 26 ⟨32+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v26_2 (t : Fin 16) : gainQ (leftGroupRow 26 ⟨32+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g26_raw2 t)).trans_le (pass26_2 t)
private theorem pass26_3 : ∀ t : Fin 16, shortGain g26_suffix[48+t.val]! (rowWeight (leftGroupRow 26 ⟨48+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v26_3 (t : Fin 16) : gainQ (leftGroupRow 26 ⟨48+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g26_raw3 t)).trans_le (pass26_3 t)
theorem gainBatch26 (t : Fin 64) : gainQ (leftGroupRow 26 t) ≤ 2631754 := by
  let u : Fin 16 := ⟨t.val%16,Nat.mod_lt _ (by decide)⟩
  by_cases h0 : t.val<16
  · have e : (⟨0+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ v26_0 u
  by_cases h1 : t.val<32
  · have e : (⟨16+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ v26_1 u
  by_cases h2 : t.val<48
  · have e : (⟨32+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ v26_2 u
  have e : (⟨48+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
  exact e ▸ v26_3 u
open private g27_suffix g27_raw0 g27_raw1 g27_raw2 g27_raw3 from Round2qDataRows27
private theorem pass27_0 : ∀ t : Fin 16, shortGain g27_suffix[0+t.val]! (rowWeight (leftGroupRow 27 ⟨0+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v27_0 (t : Fin 16) : gainQ (leftGroupRow 27 ⟨0+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g27_raw0 t)).trans_le (pass27_0 t)
private theorem pass27_1 : ∀ t : Fin 16, shortGain g27_suffix[16+t.val]! (rowWeight (leftGroupRow 27 ⟨16+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v27_1 (t : Fin 16) : gainQ (leftGroupRow 27 ⟨16+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g27_raw1 t)).trans_le (pass27_1 t)
private theorem pass27_2 : ∀ t : Fin 16, shortGain g27_suffix[32+t.val]! (rowWeight (leftGroupRow 27 ⟨32+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v27_2 (t : Fin 16) : gainQ (leftGroupRow 27 ⟨32+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g27_raw2 t)).trans_le (pass27_2 t)
private theorem pass27_3 : ∀ t : Fin 16, shortGain g27_suffix[48+t.val]! (rowWeight (leftGroupRow 27 ⟨48+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v27_3 (t : Fin 16) : gainQ (leftGroupRow 27 ⟨48+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g27_raw3 t)).trans_le (pass27_3 t)
theorem gainBatch27 (t : Fin 64) : gainQ (leftGroupRow 27 t) ≤ 2631754 := by
  let u : Fin 16 := ⟨t.val%16,Nat.mod_lt _ (by decide)⟩
  by_cases h0 : t.val<16
  · have e : (⟨0+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ v27_0 u
  by_cases h1 : t.val<32
  · have e : (⟨16+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ v27_1 u
  by_cases h2 : t.val<48
  · have e : (⟨32+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ v27_2 u
  have e : (⟨48+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
  exact e ▸ v27_3 u
end HopfSpec.MixedReport.LastRow
