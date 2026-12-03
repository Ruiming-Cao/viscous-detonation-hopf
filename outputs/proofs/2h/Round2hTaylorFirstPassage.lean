import Round2hTaylorSampleFull
import Round2hTaylorBounds0
namespace HopfSpec.Round2hTaylor.Arc671
theorem first_passage :
    CoarseEuler.passage (1/128) (boxSet (inlet (table 0 0))) (boxSet (out 0)) := by
  have h := numeric0_0
  simp only [check,Bool.and_eq_true,decide_eq_true_eq] at h
  have fit : check physical (table 0 0) (1/128) 16 64 21 = true := by
    simp only [check,Bool.and_eq_true,decide_eq_true_eq]
    exact ⟨h.1,fun j=>h.2 ⟨j.val,by have := j.isLt; omega⟩⟩
  simpa only [Rat.cast_div,Rat.cast_one,Rat.cast_ofNat] using certified_passage physical_valid (by norm_num) fit numeric0_1 tube0 end0

#print axioms first_passage
end HopfSpec.Round2hTaylor.Arc671
