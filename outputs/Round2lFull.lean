import Round2kResult

noncomputable section
namespace HopfSpec.MixedReport
open PhysicalMatching FrozenMatching LeftArc.WeightedBatch
open private selectArcs from Round2jPrefix
open private keep from Round2hReuse464
open private with_last from Round2iMixedBudget

private theorem select_all : selectArcs 208 = keep := by
  ext x i k
  by_cases h : i.val < 48
  · have h' : ¬ activeArc 208 i := fun ha => (not_le.mpr h) ha.1
    simp [selectArcs,keep,h,h']
  · have h' : activeArc 208 i := ⟨Nat.le_of_not_lt h,by have := i.isLt; omega⟩
    simp [selectArcs,keep,h,h']

theorem all_jumps : partialJumps 208 = prefixJumps endpoint := by
  rw [part464_add_tail]
  funext p
  simp [partialJumps,last208,select_all]

theorem all_trial (v : NodeArray) (q : Row) : partialTrial 208 v q = prefixTrial v q := by
  rw [trial464_add_tail]
  simp [partialTrial,trial208,select_all]

/-- The certified terminal quarter completes the secant estimate at spatial coordinate zero. -/
theorem full_secant
    (early : ∀ j : Fin 207, derivativeAt (batchIndex 0 (by decide) j))
    (p v : NodeArray) (hv : unitDirections v) {s : ℝ} (hs : 0 ≤ s)
    (hp : oldBoxes p ∧ tailBoxes p) (hy : oldBoxes (p+s • v) ∧ tailBoxes (p+s • v)) (q : Row) :
    |prefixJumps endpoint (p+s • v) q - prefixJumps endpoint p q - s*prefixTrial v q| / (rowWeight q : ℝ)
      ≤ s*(103422 / 10^6) := by
  have last : derivativeAt 255 := by
    intro x hx k j
    simpa only [(terminal_same.2 k j).1,(terminal_same.2 k j).2] using
      (show matrixError (fderiv ℝ endpoint x) 255 k j ∈
        Set.Icc (QuadraticReport.vLo 255 k j:ℝ) (QuadraticReport.vHi 255 k j:ℝ) from
          Round2iCertified.last_variation x hx k j)
  have hd (i) (hi : activeArc 208 i) := with_last (P := derivativeAt) early last i hi.1
  simpa only [all_jumps,all_trial] using partial_secant hd p v hv hs hp hy q

#print axioms full_secant
end HopfSpec.MixedReport
