import Round2qPhysical
import Round2qDataCore

noncomputable section
namespace HopfSpec.MixedReport
open Metric LeftArc.WeightedBatch

theorem orbit_of_enclosures
    (reports : ∀ j : Fin 164, centerAt (batchIndex 43 (by decide) j) ∧
      derivativeAt (batchIndex 43 (by decide) j))
    (rows : ∀ q, LastRow.good q)
    (ends : ∀ j k, |physicalEndpoints (fourArc j) (nodes 0 (fourArc j).castSucc) k-
      nodes 0 (fourArc j).succ k-(LastRow.mid j k : ℝ)|≤1/10^20)
    {α β : ℝ} (hk : 0 ≤ α+β) (room : α+β<406927979/10^9)
    (frozen : ∀ d, ‖fullTrialDefect d‖≤α*‖d‖)
    (variation : ∀ x∈closedBall (0:RowArray) 1, ∀ y∈closedBall (0:RowArray) 1,
      ‖fourBlockError physicalEndpoints x y‖≤β*‖y-x‖) : HasMatchedOrbit := by
  apply orbit_of_budgets reports hk (B:=3/1000) _ frozen variation (by linarith only [room])
  apply (pi_norm_le_iff_of_nonneg (by norm_num : (0:ℝ)≤3/1000)).mpr
  intro q
  exact (LastRow.apply_good physicalEndpoints (nodes 0) ends q (rows q)).le

#print axioms orbit_of_enclosures
end HopfSpec.MixedReport
