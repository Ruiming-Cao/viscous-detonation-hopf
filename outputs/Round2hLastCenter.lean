import Round2hTaylorActual
import Round2hArcChain

noncomputable section
open Set
namespace HopfSpec.PhysicalMatching
open FrozenMatching LeftArc.WeightedBatch

/-- The true center jump on the physical interval [-1/4,0] lies between
    the original (signed) decimal report endpoints, in all four components. -/
theorem last_center_certified (k : Fin 4) :
    tailJumps endpoint TransitionMatching.archivedCenters 255 k ∈
      Icc (QuadraticReport.cLo 255 k:ℝ) (QuadraticReport.cHi 255 k:ℝ) :=
  Round2hArcChain.last_center_jump Round2hTaylor.Arc671.passages k

/-- The frozen candidate cannot satisfy even its last center matching equation.
    Its first component undershoots the next frozen node by more than 7e-16. -/
theorem last_center_strict :
    tailJumps endpoint TransitionMatching.archivedCenters 255 0 < -(7/10^16:ℝ) := by
  have rational : QuadraticReport.cHi 255 0 < -(7/10^16:ℚ) := by decide +kernel
  have real := (Rat.cast_lt (K:=ℝ)).mpr rational
  push_cast at real
  exact (last_center_certified 0).2.trans_lt real

theorem frozen_centers_do_not_match :
    endpoint (TransitionMatching.archivedCenters (src 255)) ≠
      TransitionMatching.archivedCenters (dst 255) := by
  intro equal
  have hz := last_center_strict
  simp only [tailJumps,equal,sub_self,Pi.zero_apply] at hz
  norm_num at hz

/-- After the certified last quarter, only the first 255 of the 256 new
    center reports are needed for the 672-quarter weighted center estimate. -/
theorem center_with_remaining (earlier : ∀ i : Fin 255, ∀ k : Fin 4,
    tailJumps endpoint TransitionMatching.archivedCenters i.castSucc k ∈
      Icc (QuadraticReport.cLo i.castSucc k:ℝ) (QuadraticReport.cHi i.castSucc k:ℝ))
    (q : Row) :
    |prefixJumps endpoint TransitionMatching.archivedCenters q|/(rowWeight q:ℝ) ≤ 43007/100000 := by
  apply physical_center _ q
  intro i k
  by_cases h : i.val<255
  · exact earlier ⟨i.val,h⟩ k
  · have e : i=255 := Fin.ext (by change i.val=255; omega)
    subst i
    exact last_center_certified k

#print axioms last_center_certified
#print axioms last_center_strict
#print axioms frozen_centers_do_not_match
#print axioms center_with_remaining
end HopfSpec.PhysicalMatching
