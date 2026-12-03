import Round2mResult
import Round2nCertified

noncomputable section
namespace HopfSpec.MixedReport
open PhysicalMatching FrozenMatching LeftArc.WeightedBatch

theorem first_43_reports (j : Fin 43) :
    centerAt (batchIndex 0 (by decide) j) ∧ derivativeAt (batchIndex 0 (by decide) j) :=
  join_reports (P := fun i => centerAt i ∧ derivativeAt i)
    (a := 0) (m := 41) (n := 2) (by decide) first_41_reports Round2nCertified.two j

theorem first507_physical_matching_test : PhysicalClosureTest 43 :=
  assembled_matching_test (prefix_of_indexed (by decide) fun j => (first_43_reports j).1)
    (prefix_of_indexed (by decide) fun j => (first_43_reports j).2)

theorem first507_center (q : Row) :
    |partialJumps 43 TransitionMatching.archivedCenters q| / (rowWeight q : ℝ) ≤ 432078 / 10^6 :=
  partial_center (prefix_of_indexed (by decide) fun j => (first_43_reports j).1) q

theorem first507_derivative {p : NodeArray} (hp : oldBoxes p) (ht : tailBoxes p)
    (v : NodeArray) (hv : unitDirections v) (q : Row) :
    |fderiv ℝ (partialJumps 43) p v q - partialTrial 43 v q| / (rowWeight q : ℝ) ≤ 103422 / 10^6 :=
  partial_derivative (prefix_of_indexed (by decide) fun j => (first_43_reports j).2) hp ht v hv q

theorem first507_secant (p v : NodeArray) (hv : unitDirections v) {s : ℝ} (hs : 0 ≤ s)
    (hp : oldBoxes p ∧ tailBoxes p) (hy : oldBoxes (p+s • v) ∧ tailBoxes (p+s • v)) (q : Row) :
    |partialJumps 43 (p+s • v) q - partialJumps 43 p q - s*partialTrial 43 v q| / (rowWeight q : ℝ)
      ≤ s*(103422 / 10^6) :=
  partial_secant (prefix_of_indexed (by decide) fun j => (first_43_reports j).2) p v hv hs hp hy q

theorem first507_weighted_secant {x y : NodeArray}
    (hx : oldBoxes x ∧ tailBoxes x) (hy : oldBoxes y ∧ tailBoxes y) :
    ‖fun q => (partialJumps 43 y q - partialJumps 43 x q - partialTrial 43 (y-x) q) /
      (rowWeight q : ℝ)‖ ≤ (103422/10^6) * weightedSize (y-x) :=
  weighted_secant (prefix_of_indexed (by decide) fun j => (first_43_reports j).2) hx hy

/-- The first 507 quarters discharge the prefix hypotheses of the matching test. -/
theorem first507_matching_test (R : RowArray → RowArray) {b k : ℝ} (hk : 0 ≤ k)
    (center : ‖R 0‖ ≤ b) (room : b+k ≤ 4645/10000)
    (rest : ∀ x ∈ Metric.closedBall (0:RowArray) 1, ∀ y ∈ Metric.closedBall (0:RowArray) 1,
      ‖(y-x) - scaledTrial 43 (y-x) - (R y-R x)‖ ≤ k*‖y-x‖) :
    ∃! z, z ∈ Metric.closedBall (0:RowArray) 1 ∧ scaledJumps 43 z + R z = 0 :=
  matching_zero_of_remainder (prefix_of_indexed (by decide) fun j => (first_43_reports j).1)
    (prefix_of_indexed (by decide) fun j => (first_43_reports j).2) R hk center room rest

theorem center_after_43
    (rest : ∀ j : Fin 164, centerAt (batchIndex 43 (by decide) j)) (q : Row) :
    |prefixJumps endpoint TransitionMatching.archivedCenters q| / (rowWeight q : ℝ) ≤ 432078 / 10^6 :=
  center_after_41 (join_reports (a := 41) (m := 2) (n := 164) (by decide)
    (fun j => (Round2nCertified.two j).1) rest) q

theorem derivative_after_43
    (rest : ∀ j : Fin 164, derivativeAt (batchIndex 43 (by decide) j))
    {p : NodeArray} (hp : oldBoxes p) (ht : tailBoxes p)
    (v : NodeArray) (hv : unitDirections v) (q : Row) :
    |fderiv ℝ (prefixJumps endpoint) p v q - prefixTrial v q| / (rowWeight q : ℝ) ≤ 103422 / 10^6 :=
  derivative_after_41 (join_reports (a := 41) (m := 2) (n := 164) (by decide)
    (fun j => (Round2nCertified.two j).2) rest) hp ht v hv q

theorem secant_after_43
    (rest : ∀ j : Fin 164, derivativeAt (batchIndex 43 (by decide) j))
    (p v : NodeArray) (hv : unitDirections v) {s : ℝ} (hs : 0 ≤ s)
    (hp : oldBoxes p ∧ tailBoxes p) (hy : oldBoxes (p+s • v) ∧ tailBoxes (p+s • v)) (q : Row) :
    |prefixJumps endpoint (p+s • v) q - prefixJumps endpoint p q - s*prefixTrial v q| / (rowWeight q : ℝ)
      ≤ s*(103422 / 10^6) :=
  full_secant (join_reports (a := 0) (m := 43) (n := 164) (by decide)
    (fun j => (first_43_reports j).2) rest) p v hv hs hp hy q

#print axioms first_43_reports
#print axioms first507_physical_matching_test
#print axioms first507_center
#print axioms first507_derivative
#print axioms first507_weighted_secant
#print axioms first507_matching_test
#print axioms first507_secant
#print axioms center_after_43
#print axioms derivative_after_43
#print axioms secant_after_43
end HopfSpec.MixedReport
