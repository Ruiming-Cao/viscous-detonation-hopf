import Round2kSecant
import Round2kCertified

noncomputable section
namespace HopfSpec.MixedReport
open PhysicalMatching FrozenMatching LeftArc.WeightedBatch

theorem first_eleven_reports (j : Fin 11) :
    centerAt (batchIndex 0 (by decide) j) ∧ derivativeAt (batchIndex 0 (by decide) j) :=
  join_reports (P := fun i => centerAt i ∧ derivativeAt i)
    (a := 0) (m := 4) (n := 7) (by decide) Round2jCertified.four Round2kCertified.seven j

theorem first475_center (q : Row) :
    |partialJumps 11 TransitionMatching.archivedCenters q| / (rowWeight q : ℝ) ≤ 432078 / 10^6 :=
  partial_center (prefix_of_indexed (by decide) fun j => (first_eleven_reports j).1) q

theorem first475_derivative {p : NodeArray} (hp : oldBoxes p) (ht : tailBoxes p)
    (v : NodeArray) (hv : unitDirections v) (q : Row) :
    |fderiv ℝ (partialJumps 11) p v q - partialTrial 11 v q| / (rowWeight q : ℝ) ≤ 103422 / 10^6 :=
  partial_derivative (prefix_of_indexed (by decide) fun j => (first_eleven_reports j).2) hp ht v hv q

theorem first475_secant (p v : NodeArray) (hv : unitDirections v) {s : ℝ} (hs : 0 ≤ s)
    (hp : oldBoxes p ∧ tailBoxes p) (hy : oldBoxes (p+s • v) ∧ tailBoxes (p+s • v)) (q : Row) :
    |partialJumps 11 (p+s • v) q - partialJumps 11 p q - s*partialTrial 11 v q| / (rowWeight q : ℝ)
      ≤ s*(103422 / 10^6) :=
  partial_secant (prefix_of_indexed (by decide) fun j => (first_eleven_reports j).2) p v hv hs hp hy q

theorem center_after_eleven
    (rest : ∀ j : Fin 196, centerAt (batchIndex 11 (by decide) j)) (q : Row) :
    |prefixJumps endpoint TransitionMatching.archivedCenters q| / (rowWeight q : ℝ) ≤ 432078 / 10^6 :=
  center_after_four (join_reports (a := 4) (m := 7) (n := 196) (by decide)
    (fun j => (Round2kCertified.seven j).1) rest) q

theorem derivative_after_eleven
    (rest : ∀ j : Fin 196, derivativeAt (batchIndex 11 (by decide) j))
    {p : NodeArray} (hp : oldBoxes p) (ht : tailBoxes p)
    (v : NodeArray) (hv : unitDirections v) (q : Row) :
    |fderiv ℝ (prefixJumps endpoint) p v q - prefixTrial v q| / (rowWeight q : ℝ) ≤ 103422 / 10^6 :=
  derivative_after_four (join_reports (a := 4) (m := 7) (n := 196) (by decide)
    (fun j => (Round2kCertified.seven j).2) rest) hp ht v hv q

#print axioms first_eleven_reports
#print axioms first475_center
#print axioms first475_derivative
#print axioms first475_secant
#print axioms center_after_eleven
#print axioms derivative_after_eleven
end HopfSpec.MixedReport
