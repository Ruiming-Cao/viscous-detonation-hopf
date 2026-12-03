import Round2iCertified
import Round2iBudget
import Round2iMixedBudget

noncomputable section
namespace HopfSpec.PhysicalMatching
open FrozenMatching LeftArc.WeightedBatch

/-- The original tight derivative reports are required on only 207 quarters. -/
theorem derivative_207 (here : earlierDerivatives) {p : NodeArray} (hp : oldBoxes p) (ht : tailBoxes p)
    (v : NodeArray) (hv : unitDirections v) (q : Row) :
    |fderiv ℝ (prefixJumps endpoint) p v q-prefixTrial v q|/(rowWeight q:ℝ)≤103402/10^6 :=
  budget_of_terminal_report Round2iCertified.last_variation here hp ht v hv q

/-- The less costly certificates on the same 207 quarters also suffice, at the stated threshold. -/
theorem mixed_derivative_207 (here : ∀ j : Fin 207, MixedReport.derivativeAt (remainingIndex (by decide) j))
    {p : NodeArray} (hp : oldBoxes p) (ht : tailBoxes p) (v : NodeArray) (hv : unitDirections v) (q : Row) :
    |fderiv ℝ (prefixJumps endpoint) p v q-prefixTrial v q|/(rowWeight q:ℝ)≤103422/10^6 :=
  MixedReport.mixed_derivative_of_terminal_report Round2iCertified.last_variation here hp ht v hv q

/-- For any two independent initial values of the last physical shooting box,
    the frozen matrix approximates the actual endpoint increment at relative
    scale 1e-6 in the input maximum norm. -/
theorem last_secant {x y : ProfilePoint} (hx : wholeBox 255 x) (hy : wholeBox 255 y) :
    ‖(endpoint x-endpoint y)-frozenOperator 255 (x-y)‖ ≤ (1/10^6:ℝ)*‖x-y‖ :=
  last_secant_of_report Round2iCertified.last_variation hx hy

theorem last_matching_correction {x y : ProfilePoint} (hx : wholeBox 255 x) (hxy : endpoint x=y) :
    (7/10^16:ℝ)<15*‖x-TransitionMatching.archivedCenters (src 255)‖+
      ‖y-TransitionMatching.archivedCenters (dst 255)‖ :=
  last_correction_of_report Round2iCertified.last_variation hx hxy

#print axioms derivative_207
#print axioms mixed_derivative_207
#print axioms last_secant
#print axioms last_matching_correction
end HopfSpec.PhysicalMatching
