import Round2jCertified
import Round2jCoverage

noncomputable section
namespace HopfSpec.MixedReport
open PhysicalMatching FrozenMatching LeftArc.WeightedBatch

private theorem checked (j : Fin 4) : centerAt (batchIndex 0 (by decide) j) ∧
    derivativeAt (batchIndex 0 (by decide) j) := Round2jCertified.four j

/-- The verified prefix from -168 to -51, with a common bound for every weighted row. -/
theorem first468_center (q : Row) :
    |partialJumps 4 TransitionMatching.archivedCenters q|/(rowWeight q:ℝ) ≤ 432078/10^6 :=
  partial_center (prefix_of_indexed (by decide) fun j=>(checked j).1) q

theorem first468_derivative {p : NodeArray} (hp : oldBoxes p) (ht : tailBoxes p)
    (v : NodeArray) (hv : unitDirections v) (q : Row) :
    |fderiv ℝ (partialJumps 4) p v q-partialTrial 4 v q|/(rowWeight q:ℝ) ≤ 103422/10^6 :=
  partial_derivative (prefix_of_indexed (by decide) fun j=>(checked j).2) hp ht v hv q

theorem center_after_four
    (rest : ∀ j : Fin 203, centerAt (batchIndex 4 (by decide) j)) (q : Row) :
    |prefixJumps endpoint TransitionMatching.archivedCenters q|/(rowWeight q:ℝ) ≤ 432078/10^6 :=
  mixed_center (join_reports (a:=0) (m:=4) (n:=203) (by decide) (fun j=>(checked j).1) rest) q

theorem derivative_after_four
    (rest : ∀ j : Fin 203, derivativeAt (batchIndex 4 (by decide) j))
    {p : NodeArray} (hp : oldBoxes p) (ht : tailBoxes p)
    (v : NodeArray) (hv : unitDirections v) (q : Row) :
    |fderiv ℝ (prefixJumps endpoint) p v q-prefixTrial v q|/(rowWeight q:ℝ)≤103422/10^6 :=
  mixed_derivative_207 (join_reports (a:=0) (m:=4) (n:=203) (by decide) (fun j=>(checked j).2) rest) hp ht v hv q

#print axioms first468_center
#print axioms first468_derivative
#print axioms center_after_four
#print axioms derivative_after_four
end HopfSpec.MixedReport
