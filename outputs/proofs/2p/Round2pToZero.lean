import Round2nSystem
import Round2lFull

noncomputable section
namespace HopfSpec.MixedReport
open PhysicalMatching
open private with_last from Round2iMixedBudget

/-- The first 43 and the terminal report are already certified. The remaining
    164 reports discharge the prefix of the physical matching test through ξ = 0. -/
theorem physical_closure_to_zero
    (rest : ∀ j : Fin 164,
      centerAt (batchIndex 43 (by decide) j) ∧ derivativeAt (batchIndex 43 (by decide) j)) :
    PhysicalClosureTest 208 := by
  let P := fun i => centerAt i ∧ derivativeAt i
  have early (j : Fin 207) : P (batchIndex 0 (by decide) j) :=
    join_reports (P := P) (a := 0) (m := 43) (n := 164) (by decide) first_43_reports rest j
  have last : P 255 := by
    constructor
    · intro k
      simpa only [(terminal_same.1 k).1,(terminal_same.1 k).2] using
        (show tailJumps endpoint TransitionMatching.archivedCenters 255 k ∈
          Set.Icc (QuadraticReport.cLo 255 k : ℝ) (QuadraticReport.cHi 255 k : ℝ) from
          last_center_certified k)
    · intro x hx k j
      simpa only [(terminal_same.2 k j).1,(terminal_same.2 k j).2] using
        (show matrixError (fderiv ℝ endpoint x) 255 k j ∈
          Set.Icc (QuadraticReport.vLo 255 k j : ℝ) (QuadraticReport.vHi 255 k j : ℝ) from
          Round2iCertified.last_variation x hx k j)
  have allReports (i : Fin 256) (hi : activeArc 208 i) : P i :=
    with_last (P := P) early last i hi.1
  exact assembled_matching_test (fun i hi => (allReports i hi).1)
    (fun i hi => (allReports i hi).2)

#print axioms physical_closure_to_zero
end HopfSpec.MixedReport
