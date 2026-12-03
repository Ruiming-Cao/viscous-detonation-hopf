import Round2vGain
import Round2qDataRows00
import Round2qDataRows01
import Round2qDataRows02
import Round2qDataRows03
import Round2qDataRows04
import Round2qDataRows05
import Round2qDataRows06
namespace HopfSpec.MixedReport.LastRow
open FrozenMatching LeftArc.WeightedBatch FourGain
set_option maxHeartbeats 0
set_option maxRecDepth 10000
open private g00_suffix g00_raw0 g00_raw1 g00_raw2 g00_raw3 from Round2qDataRows00
private theorem pass0_0 : ∀ t : Fin 16, shortGain g00_suffix[0+t.val]! (rowWeight (leftGroupRow 0 ⟨0+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v0_0 (t : Fin 16) : gainQ (leftGroupRow 0 ⟨0+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g00_raw0 t)).trans_le (pass0_0 t)
private theorem pass0_1 : ∀ t : Fin 16, shortGain g00_suffix[16+t.val]! (rowWeight (leftGroupRow 0 ⟨16+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v0_1 (t : Fin 16) : gainQ (leftGroupRow 0 ⟨16+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g00_raw1 t)).trans_le (pass0_1 t)
private theorem pass0_2 : ∀ t : Fin 16, shortGain g00_suffix[32+t.val]! (rowWeight (leftGroupRow 0 ⟨32+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v0_2 (t : Fin 16) : gainQ (leftGroupRow 0 ⟨32+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g00_raw2 t)).trans_le (pass0_2 t)
private theorem pass0_3 : ∀ t : Fin 16, shortGain g00_suffix[48+t.val]! (rowWeight (leftGroupRow 0 ⟨48+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v0_3 (t : Fin 16) : gainQ (leftGroupRow 0 ⟨48+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g00_raw3 t)).trans_le (pass0_3 t)
theorem gainBatch00 (t : Fin 64) : gainQ (leftGroupRow 0 t) ≤ 2631754 := by
  let u : Fin 16 := ⟨t.val%16,Nat.mod_lt _ (by decide)⟩
  by_cases h0 : t.val<16
  · have e : (⟨0+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ v0_0 u
  by_cases h1 : t.val<32
  · have e : (⟨16+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ v0_1 u
  by_cases h2 : t.val<48
  · have e : (⟨32+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ v0_2 u
  have e : (⟨48+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
  exact e ▸ v0_3 u
open private g01_suffix g01_raw0 g01_raw1 g01_raw2 g01_raw3 from Round2qDataRows01
private theorem pass1_0 : ∀ t : Fin 16, shortGain g01_suffix[0+t.val]! (rowWeight (leftGroupRow 1 ⟨0+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v1_0 (t : Fin 16) : gainQ (leftGroupRow 1 ⟨0+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g01_raw0 t)).trans_le (pass1_0 t)
private theorem pass1_1 : ∀ t : Fin 16, shortGain g01_suffix[16+t.val]! (rowWeight (leftGroupRow 1 ⟨16+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v1_1 (t : Fin 16) : gainQ (leftGroupRow 1 ⟨16+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g01_raw1 t)).trans_le (pass1_1 t)
private theorem pass1_2 : ∀ t : Fin 16, shortGain g01_suffix[32+t.val]! (rowWeight (leftGroupRow 1 ⟨32+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v1_2 (t : Fin 16) : gainQ (leftGroupRow 1 ⟨32+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g01_raw2 t)).trans_le (pass1_2 t)
private theorem pass1_3 : ∀ t : Fin 16, shortGain g01_suffix[48+t.val]! (rowWeight (leftGroupRow 1 ⟨48+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v1_3 (t : Fin 16) : gainQ (leftGroupRow 1 ⟨48+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g01_raw3 t)).trans_le (pass1_3 t)
theorem gainBatch01 (t : Fin 64) : gainQ (leftGroupRow 1 t) ≤ 2631754 := by
  let u : Fin 16 := ⟨t.val%16,Nat.mod_lt _ (by decide)⟩
  by_cases h0 : t.val<16
  · have e : (⟨0+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ v1_0 u
  by_cases h1 : t.val<32
  · have e : (⟨16+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ v1_1 u
  by_cases h2 : t.val<48
  · have e : (⟨32+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ v1_2 u
  have e : (⟨48+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
  exact e ▸ v1_3 u
open private g02_suffix g02_raw0 g02_raw1 g02_raw2 g02_raw3 from Round2qDataRows02
private theorem pass2_0 : ∀ t : Fin 16, shortGain g02_suffix[0+t.val]! (rowWeight (leftGroupRow 2 ⟨0+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v2_0 (t : Fin 16) : gainQ (leftGroupRow 2 ⟨0+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g02_raw0 t)).trans_le (pass2_0 t)
private theorem pass2_1 : ∀ t : Fin 16, shortGain g02_suffix[16+t.val]! (rowWeight (leftGroupRow 2 ⟨16+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v2_1 (t : Fin 16) : gainQ (leftGroupRow 2 ⟨16+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g02_raw1 t)).trans_le (pass2_1 t)
private theorem pass2_2 : ∀ t : Fin 16, shortGain g02_suffix[32+t.val]! (rowWeight (leftGroupRow 2 ⟨32+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v2_2 (t : Fin 16) : gainQ (leftGroupRow 2 ⟨32+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g02_raw2 t)).trans_le (pass2_2 t)
private theorem pass2_3 : ∀ t : Fin 16, shortGain g02_suffix[48+t.val]! (rowWeight (leftGroupRow 2 ⟨48+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v2_3 (t : Fin 16) : gainQ (leftGroupRow 2 ⟨48+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g02_raw3 t)).trans_le (pass2_3 t)
theorem gainBatch02 (t : Fin 64) : gainQ (leftGroupRow 2 t) ≤ 2631754 := by
  let u : Fin 16 := ⟨t.val%16,Nat.mod_lt _ (by decide)⟩
  by_cases h0 : t.val<16
  · have e : (⟨0+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ v2_0 u
  by_cases h1 : t.val<32
  · have e : (⟨16+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ v2_1 u
  by_cases h2 : t.val<48
  · have e : (⟨32+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ v2_2 u
  have e : (⟨48+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
  exact e ▸ v2_3 u
open private g03_suffix g03_raw0 g03_raw1 g03_raw2 g03_raw3 from Round2qDataRows03
private theorem pass3_0 : ∀ t : Fin 16, shortGain g03_suffix[0+t.val]! (rowWeight (leftGroupRow 3 ⟨0+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v3_0 (t : Fin 16) : gainQ (leftGroupRow 3 ⟨0+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g03_raw0 t)).trans_le (pass3_0 t)
private theorem pass3_1 : ∀ t : Fin 16, shortGain g03_suffix[16+t.val]! (rowWeight (leftGroupRow 3 ⟨16+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v3_1 (t : Fin 16) : gainQ (leftGroupRow 3 ⟨16+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g03_raw1 t)).trans_le (pass3_1 t)
private theorem pass3_2 : ∀ t : Fin 16, shortGain g03_suffix[32+t.val]! (rowWeight (leftGroupRow 3 ⟨32+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v3_2 (t : Fin 16) : gainQ (leftGroupRow 3 ⟨32+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g03_raw2 t)).trans_le (pass3_2 t)
private theorem pass3_3 : ∀ t : Fin 16, shortGain g03_suffix[48+t.val]! (rowWeight (leftGroupRow 3 ⟨48+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v3_3 (t : Fin 16) : gainQ (leftGroupRow 3 ⟨48+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g03_raw3 t)).trans_le (pass3_3 t)
theorem gainBatch03 (t : Fin 64) : gainQ (leftGroupRow 3 t) ≤ 2631754 := by
  let u : Fin 16 := ⟨t.val%16,Nat.mod_lt _ (by decide)⟩
  by_cases h0 : t.val<16
  · have e : (⟨0+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ v3_0 u
  by_cases h1 : t.val<32
  · have e : (⟨16+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ v3_1 u
  by_cases h2 : t.val<48
  · have e : (⟨32+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ v3_2 u
  have e : (⟨48+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
  exact e ▸ v3_3 u
open private g04_suffix g04_raw0 g04_raw1 g04_raw2 g04_raw3 from Round2qDataRows04
private theorem pass4_0 : ∀ t : Fin 16, shortGain g04_suffix[0+t.val]! (rowWeight (leftGroupRow 4 ⟨0+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v4_0 (t : Fin 16) : gainQ (leftGroupRow 4 ⟨0+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g04_raw0 t)).trans_le (pass4_0 t)
private theorem pass4_1 : ∀ t : Fin 16, shortGain g04_suffix[16+t.val]! (rowWeight (leftGroupRow 4 ⟨16+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v4_1 (t : Fin 16) : gainQ (leftGroupRow 4 ⟨16+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g04_raw1 t)).trans_le (pass4_1 t)
private theorem pass4_2 : ∀ t : Fin 16, shortGain g04_suffix[32+t.val]! (rowWeight (leftGroupRow 4 ⟨32+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v4_2 (t : Fin 16) : gainQ (leftGroupRow 4 ⟨32+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g04_raw2 t)).trans_le (pass4_2 t)
private theorem pass4_3 : ∀ t : Fin 16, shortGain g04_suffix[48+t.val]! (rowWeight (leftGroupRow 4 ⟨48+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v4_3 (t : Fin 16) : gainQ (leftGroupRow 4 ⟨48+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g04_raw3 t)).trans_le (pass4_3 t)
theorem gainBatch04 (t : Fin 64) : gainQ (leftGroupRow 4 t) ≤ 2631754 := by
  let u : Fin 16 := ⟨t.val%16,Nat.mod_lt _ (by decide)⟩
  by_cases h0 : t.val<16
  · have e : (⟨0+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ v4_0 u
  by_cases h1 : t.val<32
  · have e : (⟨16+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ v4_1 u
  by_cases h2 : t.val<48
  · have e : (⟨32+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ v4_2 u
  have e : (⟨48+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
  exact e ▸ v4_3 u
open private g05_suffix g05_raw0 g05_raw1 g05_raw2 g05_raw3 from Round2qDataRows05
private theorem pass5_0 : ∀ t : Fin 16, shortGain g05_suffix[0+t.val]! (rowWeight (leftGroupRow 5 ⟨0+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v5_0 (t : Fin 16) : gainQ (leftGroupRow 5 ⟨0+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g05_raw0 t)).trans_le (pass5_0 t)
private theorem pass5_1 : ∀ t : Fin 16, shortGain g05_suffix[16+t.val]! (rowWeight (leftGroupRow 5 ⟨16+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v5_1 (t : Fin 16) : gainQ (leftGroupRow 5 ⟨16+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g05_raw1 t)).trans_le (pass5_1 t)
private theorem pass5_2 : ∀ t : Fin 16, shortGain g05_suffix[32+t.val]! (rowWeight (leftGroupRow 5 ⟨32+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v5_2 (t : Fin 16) : gainQ (leftGroupRow 5 ⟨32+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g05_raw2 t)).trans_le (pass5_2 t)
private theorem pass5_3 : ∀ t : Fin 16, shortGain g05_suffix[48+t.val]! (rowWeight (leftGroupRow 5 ⟨48+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v5_3 (t : Fin 16) : gainQ (leftGroupRow 5 ⟨48+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g05_raw3 t)).trans_le (pass5_3 t)
theorem gainBatch05 (t : Fin 64) : gainQ (leftGroupRow 5 t) ≤ 2631754 := by
  let u : Fin 16 := ⟨t.val%16,Nat.mod_lt _ (by decide)⟩
  by_cases h0 : t.val<16
  · have e : (⟨0+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ v5_0 u
  by_cases h1 : t.val<32
  · have e : (⟨16+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ v5_1 u
  by_cases h2 : t.val<48
  · have e : (⟨32+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ v5_2 u
  have e : (⟨48+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
  exact e ▸ v5_3 u
open private g06_suffix g06_raw0 g06_raw1 g06_raw2 g06_raw3 from Round2qDataRows06
private theorem pass6_0 : ∀ t : Fin 16, shortGain g06_suffix[0+t.val]! (rowWeight (leftGroupRow 6 ⟨0+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v6_0 (t : Fin 16) : gainQ (leftGroupRow 6 ⟨0+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g06_raw0 t)).trans_le (pass6_0 t)
private theorem pass6_1 : ∀ t : Fin 16, shortGain g06_suffix[16+t.val]! (rowWeight (leftGroupRow 6 ⟨16+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v6_1 (t : Fin 16) : gainQ (leftGroupRow 6 ⟨16+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g06_raw1 t)).trans_le (pass6_1 t)
private theorem pass6_2 : ∀ t : Fin 16, shortGain g06_suffix[32+t.val]! (rowWeight (leftGroupRow 6 ⟨32+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v6_2 (t : Fin 16) : gainQ (leftGroupRow 6 ⟨32+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g06_raw2 t)).trans_le (pass6_2 t)
private theorem pass6_3 : ∀ t : Fin 16, shortGain g06_suffix[48+t.val]! (rowWeight (leftGroupRow 6 ⟨48+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v6_3 (t : Fin 16) : gainQ (leftGroupRow 6 ⟨48+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g06_raw3 t)).trans_le (pass6_3 t)
theorem gainBatch06 (t : Fin 64) : gainQ (leftGroupRow 6 t) ≤ 2631754 := by
  let u : Fin 16 := ⟨t.val%16,Nat.mod_lt _ (by decide)⟩
  by_cases h0 : t.val<16
  · have e : (⟨0+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ v6_0 u
  by_cases h1 : t.val<32
  · have e : (⟨16+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ v6_1 u
  by_cases h2 : t.val<48
  · have e : (⟨32+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ v6_2 u
  have e : (⟨48+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
  exact e ▸ v6_3 u
end HopfSpec.MixedReport.LastRow
