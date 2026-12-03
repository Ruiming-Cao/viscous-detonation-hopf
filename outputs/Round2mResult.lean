import Round2mClosure
import Round2mCertified

noncomputable section
namespace HopfSpec.MixedReport
open PhysicalMatching FrozenMatching LeftArc.WeightedBatch

theorem first_41_reports (j : Fin 41) :
    centerAt (batchIndex 0 (by decide) j) ∧ derivativeAt (batchIndex 0 (by decide) j) :=
  join_reports (P := fun i => centerAt i ∧ derivativeAt i)
    (a := 0) (m := 23) (n := 18) (by decide) first_23_reports Round2mCertified.eighteen j

theorem first505_physical_matching_test : PhysicalClosureTest 41 :=
  assembled_matching_test (prefix_of_indexed (by decide) fun j => (first_41_reports j).1)
    (prefix_of_indexed (by decide) fun j => (first_41_reports j).2)

theorem first505_center (q : Row) :
    |partialJumps 41 TransitionMatching.archivedCenters q| / (rowWeight q : ℝ) ≤ 432078 / 10^6 :=
  partial_center (prefix_of_indexed (by decide) fun j => (first_41_reports j).1) q

theorem first505_derivative {p : NodeArray} (hp : oldBoxes p) (ht : tailBoxes p)
    (v : NodeArray) (hv : unitDirections v) (q : Row) :
    |fderiv ℝ (partialJumps 41) p v q - partialTrial 41 v q| / (rowWeight q : ℝ) ≤ 103422 / 10^6 :=
  partial_derivative (prefix_of_indexed (by decide) fun j => (first_41_reports j).2) hp ht v hv q

theorem first505_secant (p v : NodeArray) (hv : unitDirections v) {s : ℝ} (hs : 0 ≤ s)
    (hp : oldBoxes p ∧ tailBoxes p) (hy : oldBoxes (p+s • v) ∧ tailBoxes (p+s • v)) (q : Row) :
    |partialJumps 41 (p+s • v) q - partialJumps 41 p q - s*partialTrial 41 v q| / (rowWeight q : ℝ)
      ≤ s*(103422 / 10^6) :=
  partial_secant (prefix_of_indexed (by decide) fun j => (first_41_reports j).2) p v hv hs hp hy q

theorem first505_weighted_secant {x y : NodeArray}
    (hx : oldBoxes x ∧ tailBoxes x) (hy : oldBoxes y ∧ tailBoxes y) :
    ‖fun q => (partialJumps 41 y q - partialJumps 41 x q - partialTrial 41 (y-x) q) /
      (rowWeight q : ℝ)‖ ≤ (103422/10^6) * weightedSize (y-x) :=
  weighted_secant (prefix_of_indexed (by decide) fun j => (first_41_reports j).2) hx hy

/-- The first 505 quarters discharge the prefix hypotheses of the matching test. -/
theorem first505_matching_test (R : RowArray → RowArray) {b k : ℝ} (hk : 0 ≤ k)
    (center : ‖R 0‖ ≤ b) (room : b+k ≤ 4645/10000)
    (rest : ∀ x ∈ Metric.closedBall (0:RowArray) 1, ∀ y ∈ Metric.closedBall (0:RowArray) 1,
      ‖(y-x) - scaledTrial 41 (y-x) - (R y-R x)‖ ≤ k*‖y-x‖) :
    ∃! z, z ∈ Metric.closedBall (0:RowArray) 1 ∧ scaledJumps 41 z + R z = 0 :=
  matching_zero_of_remainder (prefix_of_indexed (by decide) fun j => (first_41_reports j).1)
    (prefix_of_indexed (by decide) fun j => (first_41_reports j).2) R hk center room rest

theorem center_after_41
    (rest : ∀ j : Fin 166, centerAt (batchIndex 41 (by decide) j)) (q : Row) :
    |prefixJumps endpoint TransitionMatching.archivedCenters q| / (rowWeight q : ℝ) ≤ 432078 / 10^6 :=
  center_after_23 (join_reports (a := 23) (m := 18) (n := 166) (by decide)
    (fun j => (Round2mCertified.eighteen j).1) rest) q

theorem derivative_after_41
    (rest : ∀ j : Fin 166, derivativeAt (batchIndex 41 (by decide) j))
    {p : NodeArray} (hp : oldBoxes p) (ht : tailBoxes p)
    (v : NodeArray) (hv : unitDirections v) (q : Row) :
    |fderiv ℝ (prefixJumps endpoint) p v q - prefixTrial v q| / (rowWeight q : ℝ) ≤ 103422 / 10^6 :=
  derivative_after_23 (join_reports (a := 23) (m := 18) (n := 166) (by decide)
    (fun j => (Round2mCertified.eighteen j).2) rest) hp ht v hv q

theorem secant_after_41
    (rest : ∀ j : Fin 166, derivativeAt (batchIndex 41 (by decide) j))
    (p v : NodeArray) (hv : unitDirections v) {s : ℝ} (hs : 0 ≤ s)
    (hp : oldBoxes p ∧ tailBoxes p) (hy : oldBoxes (p+s • v) ∧ tailBoxes (p+s • v)) (q : Row) :
    |prefixJumps endpoint (p+s • v) q - prefixJumps endpoint p q - s*prefixTrial v q| / (rowWeight q : ℝ)
      ≤ s*(103422 / 10^6) :=
  full_secant (join_reports (a := 0) (m := 41) (n := 166) (by decide)
    (fun j => (first_41_reports j).2) rest) p v hv hs hp hy q

#print axioms first_41_reports
#print axioms first505_physical_matching_test
#print axioms first505_center
#print axioms first505_derivative
#print axioms first505_weighted_secant
#print axioms first505_matching_test
#print axioms first505_secant
#print axioms center_after_41
#print axioms derivative_after_41
#print axioms secant_after_41
end HopfSpec.MixedReport
