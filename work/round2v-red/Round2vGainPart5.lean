import Round2vGain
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
private theorem pass35_0 : ∀ t : Fin 16, shortGain g35_suffix[0+t.val]! (rowWeight (leftGroupRow 35 ⟨0+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v35_0 (t : Fin 16) : gainQ (leftGroupRow 35 ⟨0+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g35_raw0 t)).trans_le (pass35_0 t)
private theorem pass35_1 : ∀ t : Fin 16, shortGain g35_suffix[16+t.val]! (rowWeight (leftGroupRow 35 ⟨16+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v35_1 (t : Fin 16) : gainQ (leftGroupRow 35 ⟨16+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g35_raw1 t)).trans_le (pass35_1 t)
private theorem pass35_2 : ∀ t : Fin 16, shortGain g35_suffix[32+t.val]! (rowWeight (leftGroupRow 35 ⟨32+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v35_2 (t : Fin 16) : gainQ (leftGroupRow 35 ⟨32+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g35_raw2 t)).trans_le (pass35_2 t)
private theorem pass35_3 : ∀ t : Fin 16, shortGain g35_suffix[48+t.val]! (rowWeight (leftGroupRow 35 ⟨48+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v35_3 (t : Fin 16) : gainQ (leftGroupRow 35 ⟨48+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g35_raw3 t)).trans_le (pass35_3 t)
theorem gainBatch35 (t : Fin 64) : gainQ (leftGroupRow 35 t) ≤ 2631754 := by
  let u : Fin 16 := ⟨t.val%16,Nat.mod_lt _ (by decide)⟩
  by_cases h0 : t.val<16
  · have e : (⟨0+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ v35_0 u
  by_cases h1 : t.val<32
  · have e : (⟨16+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ v35_1 u
  by_cases h2 : t.val<48
  · have e : (⟨32+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ v35_2 u
  have e : (⟨48+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
  exact e ▸ v35_3 u
open private g36_suffix g36_raw0 g36_raw1 g36_raw2 g36_raw3 from Round2qDataRows36
private theorem pass36_0 : ∀ t : Fin 16, shortGain g36_suffix[0+t.val]! (rowWeight (leftGroupRow 36 ⟨0+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v36_0 (t : Fin 16) : gainQ (leftGroupRow 36 ⟨0+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g36_raw0 t)).trans_le (pass36_0 t)
private theorem pass36_1 : ∀ t : Fin 16, shortGain g36_suffix[16+t.val]! (rowWeight (leftGroupRow 36 ⟨16+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v36_1 (t : Fin 16) : gainQ (leftGroupRow 36 ⟨16+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g36_raw1 t)).trans_le (pass36_1 t)
private theorem pass36_2 : ∀ t : Fin 16, shortGain g36_suffix[32+t.val]! (rowWeight (leftGroupRow 36 ⟨32+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v36_2 (t : Fin 16) : gainQ (leftGroupRow 36 ⟨32+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g36_raw2 t)).trans_le (pass36_2 t)
private theorem pass36_3 : ∀ t : Fin 16, shortGain g36_suffix[48+t.val]! (rowWeight (leftGroupRow 36 ⟨48+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v36_3 (t : Fin 16) : gainQ (leftGroupRow 36 ⟨48+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g36_raw3 t)).trans_le (pass36_3 t)
theorem gainBatch36 (t : Fin 64) : gainQ (leftGroupRow 36 t) ≤ 2631754 := by
  let u : Fin 16 := ⟨t.val%16,Nat.mod_lt _ (by decide)⟩
  by_cases h0 : t.val<16
  · have e : (⟨0+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ v36_0 u
  by_cases h1 : t.val<32
  · have e : (⟨16+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ v36_1 u
  by_cases h2 : t.val<48
  · have e : (⟨32+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ v36_2 u
  have e : (⟨48+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
  exact e ▸ v36_3 u
open private g37_suffix g37_raw0 g37_raw1 g37_raw2 g37_raw3 from Round2qDataRows37
private theorem pass37_0 : ∀ t : Fin 16, shortGain g37_suffix[0+t.val]! (rowWeight (leftGroupRow 37 ⟨0+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v37_0 (t : Fin 16) : gainQ (leftGroupRow 37 ⟨0+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g37_raw0 t)).trans_le (pass37_0 t)
private theorem pass37_1 : ∀ t : Fin 16, shortGain g37_suffix[16+t.val]! (rowWeight (leftGroupRow 37 ⟨16+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v37_1 (t : Fin 16) : gainQ (leftGroupRow 37 ⟨16+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g37_raw1 t)).trans_le (pass37_1 t)
private theorem pass37_2 : ∀ t : Fin 16, shortGain g37_suffix[32+t.val]! (rowWeight (leftGroupRow 37 ⟨32+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v37_2 (t : Fin 16) : gainQ (leftGroupRow 37 ⟨32+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g37_raw2 t)).trans_le (pass37_2 t)
private theorem pass37_3 : ∀ t : Fin 16, shortGain g37_suffix[48+t.val]! (rowWeight (leftGroupRow 37 ⟨48+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v37_3 (t : Fin 16) : gainQ (leftGroupRow 37 ⟨48+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g37_raw3 t)).trans_le (pass37_3 t)
theorem gainBatch37 (t : Fin 64) : gainQ (leftGroupRow 37 t) ≤ 2631754 := by
  let u : Fin 16 := ⟨t.val%16,Nat.mod_lt _ (by decide)⟩
  by_cases h0 : t.val<16
  · have e : (⟨0+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ v37_0 u
  by_cases h1 : t.val<32
  · have e : (⟨16+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ v37_1 u
  by_cases h2 : t.val<48
  · have e : (⟨32+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ v37_2 u
  have e : (⟨48+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
  exact e ▸ v37_3 u
open private g38_suffix g38_raw0 g38_raw1 g38_raw2 g38_raw3 from Round2qDataRows38
private theorem pass38_0 : ∀ t : Fin 16, shortGain g38_suffix[0+t.val]! (rowWeight (leftGroupRow 38 ⟨0+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v38_0 (t : Fin 16) : gainQ (leftGroupRow 38 ⟨0+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g38_raw0 t)).trans_le (pass38_0 t)
private theorem pass38_1 : ∀ t : Fin 16, shortGain g38_suffix[16+t.val]! (rowWeight (leftGroupRow 38 ⟨16+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v38_1 (t : Fin 16) : gainQ (leftGroupRow 38 ⟨16+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g38_raw1 t)).trans_le (pass38_1 t)
private theorem pass38_2 : ∀ t : Fin 16, shortGain g38_suffix[32+t.val]! (rowWeight (leftGroupRow 38 ⟨32+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v38_2 (t : Fin 16) : gainQ (leftGroupRow 38 ⟨32+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g38_raw2 t)).trans_le (pass38_2 t)
private theorem pass38_3 : ∀ t : Fin 16, shortGain g38_suffix[48+t.val]! (rowWeight (leftGroupRow 38 ⟨48+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v38_3 (t : Fin 16) : gainQ (leftGroupRow 38 ⟨48+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g38_raw3 t)).trans_le (pass38_3 t)
theorem gainBatch38 (t : Fin 64) : gainQ (leftGroupRow 38 t) ≤ 2631754 := by
  let u : Fin 16 := ⟨t.val%16,Nat.mod_lt _ (by decide)⟩
  by_cases h0 : t.val<16
  · have e : (⟨0+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ v38_0 u
  by_cases h1 : t.val<32
  · have e : (⟨16+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ v38_1 u
  by_cases h2 : t.val<48
  · have e : (⟨32+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ v38_2 u
  have e : (⟨48+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
  exact e ▸ v38_3 u
open private g39_suffix g39_raw0 g39_raw1 g39_raw2 g39_raw3 from Round2qDataRows39
private theorem pass39_0 : ∀ t : Fin 16, shortGain g39_suffix[0+t.val]! (rowWeight (leftGroupRow 39 ⟨0+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v39_0 (t : Fin 16) : gainQ (leftGroupRow 39 ⟨0+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g39_raw0 t)).trans_le (pass39_0 t)
private theorem pass39_1 : ∀ t : Fin 16, shortGain g39_suffix[16+t.val]! (rowWeight (leftGroupRow 39 ⟨16+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v39_1 (t : Fin 16) : gainQ (leftGroupRow 39 ⟨16+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g39_raw1 t)).trans_le (pass39_1 t)
private theorem pass39_2 : ∀ t : Fin 16, shortGain g39_suffix[32+t.val]! (rowWeight (leftGroupRow 39 ⟨32+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v39_2 (t : Fin 16) : gainQ (leftGroupRow 39 ⟨32+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g39_raw2 t)).trans_le (pass39_2 t)
private theorem pass39_3 : ∀ t : Fin 16, shortGain g39_suffix[48+t.val]! (rowWeight (leftGroupRow 39 ⟨48+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v39_3 (t : Fin 16) : gainQ (leftGroupRow 39 ⟨48+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g39_raw3 t)).trans_le (pass39_3 t)
theorem gainBatch39 (t : Fin 64) : gainQ (leftGroupRow 39 t) ≤ 2631754 := by
  let u : Fin 16 := ⟨t.val%16,Nat.mod_lt _ (by decide)⟩
  by_cases h0 : t.val<16
  · have e : (⟨0+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ v39_0 u
  by_cases h1 : t.val<32
  · have e : (⟨16+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ v39_1 u
  by_cases h2 : t.val<48
  · have e : (⟨32+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ v39_2 u
  have e : (⟨48+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
  exact e ▸ v39_3 u
open private g40_suffix g40_raw0 g40_raw1 g40_raw2 g40_raw3 from Round2qDataRows40
private theorem pass40_0 : ∀ t : Fin 16, shortGain g40_suffix[0+t.val]! (rowWeight (leftGroupRow 40 ⟨0+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v40_0 (t : Fin 16) : gainQ (leftGroupRow 40 ⟨0+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g40_raw0 t)).trans_le (pass40_0 t)
private theorem pass40_1 : ∀ t : Fin 16, shortGain g40_suffix[16+t.val]! (rowWeight (leftGroupRow 40 ⟨16+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v40_1 (t : Fin 16) : gainQ (leftGroupRow 40 ⟨16+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g40_raw1 t)).trans_le (pass40_1 t)
private theorem pass40_2 : ∀ t : Fin 16, shortGain g40_suffix[32+t.val]! (rowWeight (leftGroupRow 40 ⟨32+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v40_2 (t : Fin 16) : gainQ (leftGroupRow 40 ⟨32+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g40_raw2 t)).trans_le (pass40_2 t)
private theorem pass40_3 : ∀ t : Fin 16, shortGain g40_suffix[48+t.val]! (rowWeight (leftGroupRow 40 ⟨48+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v40_3 (t : Fin 16) : gainQ (leftGroupRow 40 ⟨48+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g40_raw3 t)).trans_le (pass40_3 t)
theorem gainBatch40 (t : Fin 64) : gainQ (leftGroupRow 40 t) ≤ 2631754 := by
  let u : Fin 16 := ⟨t.val%16,Nat.mod_lt _ (by decide)⟩
  by_cases h0 : t.val<16
  · have e : (⟨0+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ v40_0 u
  by_cases h1 : t.val<32
  · have e : (⟨16+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ v40_1 u
  by_cases h2 : t.val<48
  · have e : (⟨32+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ v40_2 u
  have e : (⟨48+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
  exact e ▸ v40_3 u
open private g41_suffix g41_raw0 g41_raw1 g41_raw2 g41_raw3 from Round2qDataRows41
private theorem pass41_0 : ∀ t : Fin 16, shortGain g41_suffix[0+t.val]! (rowWeight (leftGroupRow 41 ⟨0+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v41_0 (t : Fin 16) : gainQ (leftGroupRow 41 ⟨0+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g41_raw0 t)).trans_le (pass41_0 t)
private theorem pass41_1 : ∀ t : Fin 16, shortGain g41_suffix[16+t.val]! (rowWeight (leftGroupRow 41 ⟨16+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v41_1 (t : Fin 16) : gainQ (leftGroupRow 41 ⟨16+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g41_raw1 t)).trans_le (pass41_1 t)
private theorem pass41_2 : ∀ t : Fin 16, shortGain g41_suffix[32+t.val]! (rowWeight (leftGroupRow 41 ⟨32+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v41_2 (t : Fin 16) : gainQ (leftGroupRow 41 ⟨32+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g41_raw2 t)).trans_le (pass41_2 t)
private theorem pass41_3 : ∀ t : Fin 16, shortGain g41_suffix[48+t.val]! (rowWeight (leftGroupRow 41 ⟨48+t.val,by omega⟩)) ≤ 2631754 := by decide +kernel
private theorem v41_3 (t : Fin 16) : gainQ (leftGroupRow 41 ⟨48+t.val,by omega⟩) ≤ 2631754 :=
  (gainQ_short _ _ (g41_raw3 t)).trans_le (pass41_3 t)
theorem gainBatch41 (t : Fin 64) : gainQ (leftGroupRow 41 t) ≤ 2631754 := by
  let u : Fin 16 := ⟨t.val%16,Nat.mod_lt _ (by decide)⟩
  by_cases h0 : t.val<16
  · have e : (⟨0+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ v41_0 u
  by_cases h1 : t.val<32
  · have e : (⟨16+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ v41_1 u
  by_cases h2 : t.val<48
  · have e : (⟨32+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
    exact e ▸ v41_2 u
  have e : (⟨48+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)
  exact e ▸ v41_3 u
end HopfSpec.MixedReport.LastRow
