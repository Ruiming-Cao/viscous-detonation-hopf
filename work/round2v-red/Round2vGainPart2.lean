import Round2vGain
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
private theorem pass14_0 : ∀ t : Fin 16, shortGain g14_suffix[0+t.val]! (rowWeight (leftGroupRow 14 ⟨0+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v14_0 (t : Fin 16) : gainQ (leftGroupRow 14 ⟨0+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g14_raw0 t)).trans_le (pass14_0 t)
private theorem pass14_1 : ∀ t : Fin 16, shortGain g14_suffix[16+t.val]! (rowWeight (leftGroupRow 14 ⟨16+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v14_1 (t : Fin 16) : gainQ (leftGroupRow 14 ⟨16+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g14_raw1 t)).trans_le (pass14_1 t)
private theorem pass14_2 : ∀ t : Fin 16, shortGain g14_suffix[32+t.val]! (rowWeight (leftGroupRow 14 ⟨32+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v14_2 (t : Fin 16) : gainQ (leftGroupRow 14 ⟨32+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g14_raw2 t)).trans_le (pass14_2 t)
private theorem pass14_3 : ∀ t : Fin 16, shortGain g14_suffix[48+t.val]! (rowWeight (leftGroupRow 14 ⟨48+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v14_3 (t : Fin 16) : gainQ (leftGroupRow 14 ⟨48+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g14_raw3 t)).trans_le (pass14_3 t)
theorem gainBatch14 (t : Fin 64) : gainQ (leftGroupRow 14 t) ≤ 2631754 := by
  let u : Fin 16 := ⟨t.val%16,Nat.mod_lt _ (by decide)⟩
  by_cases h0 : t.val<16
  · have e : (⟨0+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ v14_0 u
  by_cases h1 : t.val<32
  · have e : (⟨16+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ v14_1 u
  by_cases h2 : t.val<48
  · have e : (⟨32+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ v14_2 u
  have e : (⟨48+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
  exact e ▸ v14_3 u
open private g15_suffix g15_raw0 g15_raw1 g15_raw2 g15_raw3 from Round2qDataRows15
private theorem pass15_0 : ∀ t : Fin 16, shortGain g15_suffix[0+t.val]! (rowWeight (leftGroupRow 15 ⟨0+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v15_0 (t : Fin 16) : gainQ (leftGroupRow 15 ⟨0+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g15_raw0 t)).trans_le (pass15_0 t)
private theorem pass15_1 : ∀ t : Fin 16, shortGain g15_suffix[16+t.val]! (rowWeight (leftGroupRow 15 ⟨16+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v15_1 (t : Fin 16) : gainQ (leftGroupRow 15 ⟨16+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g15_raw1 t)).trans_le (pass15_1 t)
private theorem pass15_2 : ∀ t : Fin 16, shortGain g15_suffix[32+t.val]! (rowWeight (leftGroupRow 15 ⟨32+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v15_2 (t : Fin 16) : gainQ (leftGroupRow 15 ⟨32+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g15_raw2 t)).trans_le (pass15_2 t)
private theorem pass15_3 : ∀ t : Fin 16, shortGain g15_suffix[48+t.val]! (rowWeight (leftGroupRow 15 ⟨48+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v15_3 (t : Fin 16) : gainQ (leftGroupRow 15 ⟨48+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g15_raw3 t)).trans_le (pass15_3 t)
theorem gainBatch15 (t : Fin 64) : gainQ (leftGroupRow 15 t) ≤ 2631754 := by
  let u : Fin 16 := ⟨t.val%16,Nat.mod_lt _ (by decide)⟩
  by_cases h0 : t.val<16
  · have e : (⟨0+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ v15_0 u
  by_cases h1 : t.val<32
  · have e : (⟨16+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ v15_1 u
  by_cases h2 : t.val<48
  · have e : (⟨32+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ v15_2 u
  have e : (⟨48+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
  exact e ▸ v15_3 u
open private g16_suffix g16_raw0 g16_raw1 g16_raw2 g16_raw3 from Round2qDataRows16
private theorem pass16_0 : ∀ t : Fin 16, shortGain g16_suffix[0+t.val]! (rowWeight (leftGroupRow 16 ⟨0+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v16_0 (t : Fin 16) : gainQ (leftGroupRow 16 ⟨0+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g16_raw0 t)).trans_le (pass16_0 t)
private theorem pass16_1 : ∀ t : Fin 16, shortGain g16_suffix[16+t.val]! (rowWeight (leftGroupRow 16 ⟨16+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v16_1 (t : Fin 16) : gainQ (leftGroupRow 16 ⟨16+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g16_raw1 t)).trans_le (pass16_1 t)
private theorem pass16_2 : ∀ t : Fin 16, shortGain g16_suffix[32+t.val]! (rowWeight (leftGroupRow 16 ⟨32+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v16_2 (t : Fin 16) : gainQ (leftGroupRow 16 ⟨32+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g16_raw2 t)).trans_le (pass16_2 t)
private theorem pass16_3 : ∀ t : Fin 16, shortGain g16_suffix[48+t.val]! (rowWeight (leftGroupRow 16 ⟨48+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v16_3 (t : Fin 16) : gainQ (leftGroupRow 16 ⟨48+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g16_raw3 t)).trans_le (pass16_3 t)
theorem gainBatch16 (t : Fin 64) : gainQ (leftGroupRow 16 t) ≤ 2631754 := by
  let u : Fin 16 := ⟨t.val%16,Nat.mod_lt _ (by decide)⟩
  by_cases h0 : t.val<16
  · have e : (⟨0+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ v16_0 u
  by_cases h1 : t.val<32
  · have e : (⟨16+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ v16_1 u
  by_cases h2 : t.val<48
  · have e : (⟨32+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ v16_2 u
  have e : (⟨48+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
  exact e ▸ v16_3 u
open private g17_suffix g17_raw0 g17_raw1 g17_raw2 g17_raw3 from Round2qDataRows17
private theorem pass17_0 : ∀ t : Fin 16, shortGain g17_suffix[0+t.val]! (rowWeight (leftGroupRow 17 ⟨0+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v17_0 (t : Fin 16) : gainQ (leftGroupRow 17 ⟨0+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g17_raw0 t)).trans_le (pass17_0 t)
private theorem pass17_1 : ∀ t : Fin 16, shortGain g17_suffix[16+t.val]! (rowWeight (leftGroupRow 17 ⟨16+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v17_1 (t : Fin 16) : gainQ (leftGroupRow 17 ⟨16+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g17_raw1 t)).trans_le (pass17_1 t)
private theorem pass17_2 : ∀ t : Fin 16, shortGain g17_suffix[32+t.val]! (rowWeight (leftGroupRow 17 ⟨32+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v17_2 (t : Fin 16) : gainQ (leftGroupRow 17 ⟨32+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g17_raw2 t)).trans_le (pass17_2 t)
private theorem pass17_3 : ∀ t : Fin 16, shortGain g17_suffix[48+t.val]! (rowWeight (leftGroupRow 17 ⟨48+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v17_3 (t : Fin 16) : gainQ (leftGroupRow 17 ⟨48+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g17_raw3 t)).trans_le (pass17_3 t)
theorem gainBatch17 (t : Fin 64) : gainQ (leftGroupRow 17 t) ≤ 2631754 := by
  let u : Fin 16 := ⟨t.val%16,Nat.mod_lt _ (by decide)⟩
  by_cases h0 : t.val<16
  · have e : (⟨0+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ v17_0 u
  by_cases h1 : t.val<32
  · have e : (⟨16+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ v17_1 u
  by_cases h2 : t.val<48
  · have e : (⟨32+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ v17_2 u
  have e : (⟨48+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
  exact e ▸ v17_3 u
open private g18_suffix g18_raw0 g18_raw1 g18_raw2 g18_raw3 from Round2qDataRows18
private theorem pass18_0 : ∀ t : Fin 16, shortGain g18_suffix[0+t.val]! (rowWeight (leftGroupRow 18 ⟨0+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v18_0 (t : Fin 16) : gainQ (leftGroupRow 18 ⟨0+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g18_raw0 t)).trans_le (pass18_0 t)
private theorem pass18_1 : ∀ t : Fin 16, shortGain g18_suffix[16+t.val]! (rowWeight (leftGroupRow 18 ⟨16+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v18_1 (t : Fin 16) : gainQ (leftGroupRow 18 ⟨16+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g18_raw1 t)).trans_le (pass18_1 t)
private theorem pass18_2 : ∀ t : Fin 16, shortGain g18_suffix[32+t.val]! (rowWeight (leftGroupRow 18 ⟨32+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v18_2 (t : Fin 16) : gainQ (leftGroupRow 18 ⟨32+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g18_raw2 t)).trans_le (pass18_2 t)
private theorem pass18_3 : ∀ t : Fin 16, shortGain g18_suffix[48+t.val]! (rowWeight (leftGroupRow 18 ⟨48+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v18_3 (t : Fin 16) : gainQ (leftGroupRow 18 ⟨48+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g18_raw3 t)).trans_le (pass18_3 t)
theorem gainBatch18 (t : Fin 64) : gainQ (leftGroupRow 18 t) ≤ 2631754 := by
  let u : Fin 16 := ⟨t.val%16,Nat.mod_lt _ (by decide)⟩
  by_cases h0 : t.val<16
  · have e : (⟨0+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ v18_0 u
  by_cases h1 : t.val<32
  · have e : (⟨16+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ v18_1 u
  by_cases h2 : t.val<48
  · have e : (⟨32+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ v18_2 u
  have e : (⟨48+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
  exact e ▸ v18_3 u
open private g19_suffix g19_raw0 g19_raw1 g19_raw2 g19_raw3 from Round2qDataRows19
private theorem pass19_0 : ∀ t : Fin 16, shortGain g19_suffix[0+t.val]! (rowWeight (leftGroupRow 19 ⟨0+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v19_0 (t : Fin 16) : gainQ (leftGroupRow 19 ⟨0+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g19_raw0 t)).trans_le (pass19_0 t)
private theorem pass19_1 : ∀ t : Fin 16, shortGain g19_suffix[16+t.val]! (rowWeight (leftGroupRow 19 ⟨16+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v19_1 (t : Fin 16) : gainQ (leftGroupRow 19 ⟨16+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g19_raw1 t)).trans_le (pass19_1 t)
private theorem pass19_2 : ∀ t : Fin 16, shortGain g19_suffix[32+t.val]! (rowWeight (leftGroupRow 19 ⟨32+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v19_2 (t : Fin 16) : gainQ (leftGroupRow 19 ⟨32+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g19_raw2 t)).trans_le (pass19_2 t)
private theorem pass19_3 : ∀ t : Fin 16, shortGain g19_suffix[48+t.val]! (rowWeight (leftGroupRow 19 ⟨48+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v19_3 (t : Fin 16) : gainQ (leftGroupRow 19 ⟨48+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g19_raw3 t)).trans_le (pass19_3 t)
theorem gainBatch19 (t : Fin 64) : gainQ (leftGroupRow 19 t) ≤ 2631754 := by
  let u : Fin 16 := ⟨t.val%16,Nat.mod_lt _ (by decide)⟩
  by_cases h0 : t.val<16
  · have e : (⟨0+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ v19_0 u
  by_cases h1 : t.val<32
  · have e : (⟨16+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ v19_1 u
  by_cases h2 : t.val<48
  · have e : (⟨32+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ v19_2 u
  have e : (⟨48+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
  exact e ▸ v19_3 u
open private g20_suffix g20_raw0 g20_raw1 g20_raw2 g20_raw3 from Round2qDataRows20
private theorem pass20_0 : ∀ t : Fin 16, shortGain g20_suffix[0+t.val]! (rowWeight (leftGroupRow 20 ⟨0+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v20_0 (t : Fin 16) : gainQ (leftGroupRow 20 ⟨0+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g20_raw0 t)).trans_le (pass20_0 t)
private theorem pass20_1 : ∀ t : Fin 16, shortGain g20_suffix[16+t.val]! (rowWeight (leftGroupRow 20 ⟨16+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v20_1 (t : Fin 16) : gainQ (leftGroupRow 20 ⟨16+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g20_raw1 t)).trans_le (pass20_1 t)
private theorem pass20_2 : ∀ t : Fin 16, shortGain g20_suffix[32+t.val]! (rowWeight (leftGroupRow 20 ⟨32+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v20_2 (t : Fin 16) : gainQ (leftGroupRow 20 ⟨32+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g20_raw2 t)).trans_le (pass20_2 t)
private theorem pass20_3 : ∀ t : Fin 16, shortGain g20_suffix[48+t.val]! (rowWeight (leftGroupRow 20 ⟨48+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v20_3 (t : Fin 16) : gainQ (leftGroupRow 20 ⟨48+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g20_raw3 t)).trans_le (pass20_3 t)
theorem gainBatch20 (t : Fin 64) : gainQ (leftGroupRow 20 t) ≤ 2631754 := by
  let u : Fin 16 := ⟨t.val%16,Nat.mod_lt _ (by decide)⟩
  by_cases h0 : t.val<16
  · have e : (⟨0+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ v20_0 u
  by_cases h1 : t.val<32
  · have e : (⟨16+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ v20_1 u
  by_cases h2 : t.val<48
  · have e : (⟨32+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ v20_2 u
  have e : (⟨48+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
  exact e ▸ v20_3 u
end HopfSpec.MixedReport.LastRow
