import QuadraticReportCaps
import TransitionNodes

namespace HopfSpec.Round2hTrace
open FrozenMatching TransitionNodes QuadraticReport

/-- Exact encoding on the common grid 2^-512. The original MPFR values on
    global arc 671 fit on it without rounding. Stages are entry, tube, highest
    scaled Taylor coefficient, and exit. -/
def centerRows : Array ℕ := packed_f64_rows "../work/round2h-671-center.bin" 128 72
def tangentRows : Array ℕ := packed_f64_rows "../work/round2h-671-variation.bin" 128 360
def code (t : Array ℕ) (s b : ℕ) : ℕ := t[4*s+b]!
def endpointTick (t : Array ℕ) (s b col side : ℕ) : ℤ :=
  let w : ℕ := (code t s b >>> (576*(2*col+side))) % 2^576
  (w : ℤ)-2^575
def endpointQ (t : Array ℕ) (s b col side : ℕ) : ℚ :=
  (endpointTick t s b col side : ℚ)/(2:ℚ)^512
def tangentColumn (k j : Fin 4) := 4+4*k.val+j.val

set_option maxRecDepth 32768
set_option maxHeartbeats 0

theorem physical_width : (32:ℚ)*(1/128)=1/4 := by norm_num

theorem center_chain : ∀ s : Fin 31, code centerRows s.val 3=code centerRows (s.val+1) 0 := by
  decide +kernel
theorem tangent_chain : ∀ s : Fin 31, code tangentRows s.val 3=code tangentRows (s.val+1) 0 := by
  decide +kernel

theorem frozen_entrance : ∀ k : Fin 4,
    endpointQ centerRows 0 0 k.val 0=raw 319 k ∧ endpointQ centerRows 0 0 k.val 1=raw 319 k ∧
    endpointQ tangentRows 0 0 k.val 0=raw 319 k-radius 319 ∧
    endpointQ tangentRows 0 0 k.val 1=raw 319 k+radius 319 := by decide +kernel

theorem unit_initial_columns : ∀ k j : Fin 4,
    endpointQ tangentRows 0 0 (tangentColumn k j) 0=(if k=j then 1 else 0) ∧
    endpointQ tangentRows 0 0 (tangentColumn k j) 1=(if k=j then 1 else 0) := by decide +kernel

theorem frozen_center_bounds : ∀ k : Fin 4,
    cLo 255 k ≤ endpointQ centerRows 31 3 k.val 0-raw 320 k ∧
    endpointQ centerRows 31 3 k.val 1-raw 320 k ≤ cHi 255 k := by decide +kernel

theorem frozen_tangent_bounds : ∀ k j : Fin 4,
    vLo 255 k j ≤ endpointQ tangentRows 31 3 (tangentColumn k j) 0-rawBlock 319 k j ∧
    endpointQ tangentRows 31 3 (tangentColumn k j) 1-rawBlock 319 k j ≤ vHi 255 k j := by
  decide +kernel

/-- Transposing the two indices would give a Jacobian error greater than three
    in one entry of the last segment. -/
theorem transpose_incompatible :
    vHi 255 1 0 < 1/1000000 ∧
    3 < endpointQ tangentRows 31 3 (tangentColumn 0 1) 0-rawBlock 319 1 0 := by decide +kernel

theorem center_report (k : Fin 4) {v : ℝ}
    (h : v ∈ Set.Icc (endpointQ centerRows 31 3 k.val 0:ℝ) (endpointQ centerRows 31 3 k.val 1:ℝ)) :
    v - center 320 k ∈ Set.Icc (cLo 255 k:ℝ) (cHi 255 k:ℝ) := by
  obtain ⟨h₁,h₂⟩ := frozen_center_bounds k
  have a := (Rat.cast_le (K:=ℝ)).mpr h₁
  have b := (Rat.cast_le (K:=ℝ)).mpr h₂
  push_cast at a b
  exact ⟨a.trans (sub_le_sub_right h.1 _), (sub_le_sub_right h.2 _).trans b⟩

theorem tangent_report (k j : Fin 4) {v : ℝ}
    (h : v ∈ Set.Icc (endpointQ tangentRows 31 3 (tangentColumn k j) 0:ℝ)
                    (endpointQ tangentRows 31 3 (tangentColumn k j) 1:ℝ)) :
    v - block 319 k j ∈ Set.Icc (vLo 255 k j:ℝ) (vHi 255 k j:ℝ) := by
  obtain ⟨h₁,h₂⟩ := frozen_tangent_bounds k j
  have a := (Rat.cast_le (K:=ℝ)).mpr h₁
  have b := (Rat.cast_le (K:=ℝ)).mpr h₂
  push_cast at a b
  exact ⟨a.trans (sub_le_sub_right h.1 _), (sub_le_sub_right h.2 _).trans b⟩

#print axioms center_chain
#print axioms tangent_chain
#print axioms frozen_entrance
#print axioms unit_initial_columns
#print axioms transpose_incompatible
#print axioms center_report
#print axioms tangent_report
end HopfSpec.Round2hTrace
