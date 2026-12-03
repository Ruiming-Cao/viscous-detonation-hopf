import Round2lFull
import Round2lCertified

noncomputable section
namespace HopfSpec.MixedReport
open PhysicalMatching FrozenMatching LeftArc.WeightedBatch

theorem first_23_reports (j : Fin 23) :
    centerAt (batchIndex 0 (by decide) j) ∧ derivativeAt (batchIndex 0 (by decide) j) :=
  join_reports (P := fun i => centerAt i ∧ derivativeAt i)
    (a := 0) (m := 11) (n := 12) (by decide) first_eleven_reports Round2lCertified.twelve j

theorem first487_center (q : Row) :
    |partialJumps 23 TransitionMatching.archivedCenters q| / (rowWeight q : ℝ) ≤ 432078 / 10^6 :=
  partial_center (prefix_of_indexed (by decide) fun j => (first_23_reports j).1) q

theorem first487_derivative {p : NodeArray} (hp : oldBoxes p) (ht : tailBoxes p)
    (v : NodeArray) (hv : unitDirections v) (q : Row) :
    |fderiv ℝ (partialJumps 23) p v q - partialTrial 23 v q| / (rowWeight q : ℝ) ≤ 103422 / 10^6 :=
  partial_derivative (prefix_of_indexed (by decide) fun j => (first_23_reports j).2) hp ht v hv q

theorem first487_secant (p v : NodeArray) (hv : unitDirections v) {s : ℝ} (hs : 0 ≤ s)
    (hp : oldBoxes p ∧ tailBoxes p) (hy : oldBoxes (p+s • v) ∧ tailBoxes (p+s • v)) (q : Row) :
    |partialJumps 23 (p+s • v) q - partialJumps 23 p q - s*partialTrial 23 v q| / (rowWeight q : ℝ)
      ≤ s*(103422 / 10^6) :=
  partial_secant (prefix_of_indexed (by decide) fun j => (first_23_reports j).2) p v hv hs hp hy q

theorem center_after_23
    (rest : ∀ j : Fin 184, centerAt (batchIndex 23 (by decide) j)) (q : Row) :
    |prefixJumps endpoint TransitionMatching.archivedCenters q| / (rowWeight q : ℝ) ≤ 432078 / 10^6 :=
  center_after_eleven (join_reports (a := 11) (m := 12) (n := 184) (by decide)
    (fun j => (Round2lCertified.twelve j).1) rest) q

theorem derivative_after_23
    (rest : ∀ j : Fin 184, derivativeAt (batchIndex 23 (by decide) j))
    {p : NodeArray} (hp : oldBoxes p) (ht : tailBoxes p)
    (v : NodeArray) (hv : unitDirections v) (q : Row) :
    |fderiv ℝ (prefixJumps endpoint) p v q - prefixTrial v q| / (rowWeight q : ℝ) ≤ 103422 / 10^6 :=
  derivative_after_eleven (join_reports (a := 11) (m := 12) (n := 184) (by decide)
    (fun j => (Round2lCertified.twelve j).2) rest) hp ht v hv q

theorem secant_after_23
    (rest : ∀ j : Fin 184, derivativeAt (batchIndex 23 (by decide) j))
    (p v : NodeArray) (hv : unitDirections v) {s : ℝ} (hs : 0 ≤ s)
    (hp : oldBoxes p ∧ tailBoxes p) (hy : oldBoxes (p+s • v) ∧ tailBoxes (p+s • v)) (q : Row) :
    |prefixJumps endpoint (p+s • v) q - prefixJumps endpoint p q - s*prefixTrial v q| / (rowWeight q : ℝ)
      ≤ s*(103422 / 10^6) :=
  full_secant (join_reports (a := 0) (m := 23) (n := 184) (by decide)
    (fun j => (first_23_reports j).2) rest) p v hv hs hp hy q

#print axioms first_23_reports
#print axioms first487_center
#print axioms first487_derivative
#print axioms first487_secant
#print axioms center_after_23
#print axioms derivative_after_23
#print axioms secant_after_23
end HopfSpec.MixedReport
