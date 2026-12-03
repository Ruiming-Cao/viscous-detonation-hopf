import Round2qDataAll
import Round2qBudget

noncomputable section
namespace HopfSpec.MixedReport
open Metric LeftArc.WeightedBatch

/-- The matrix rows and four physical flows have already been certified. The
remaining hypotheses are the physical endpoint enclosures and linear estimates. -/
theorem orbit_from_signed_jumps
    (reports : ∀ j : Fin 164, centerAt (batchIndex 43 (by decide) j) ∧
      derivativeAt (batchIndex 43 (by decide) j))
    (ends : ∀ j k, |physicalEndpoints (fourArc j) (nodes 0 (fourArc j).castSucc) k-
      nodes 0 (fourArc j).succ k-(LastRow.mid j k : ℝ)|≤1/10^20)
    {α β : ℝ} (hk : 0≤α+β) (room : α+β<406927979/10^9)
    (frozen : ∀ d, ‖fullTrialDefect d‖≤α*‖d‖)
    (variation : ∀ x∈closedBall (0:RowArray) 1, ∀ y∈closedBall (0:RowArray) 1,
      ‖fourBlockError physicalEndpoints x y‖≤β*‖y-x‖) : HasMatchedOrbit :=
  orbit_of_enclosures reports LastRow.every_row ends hk room frozen variation

#print axioms orbit_from_signed_jumps
end HopfSpec.MixedReport
