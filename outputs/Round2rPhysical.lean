import Round2qDataOrbit
import Round2qMatrixNorm
import Round2rTolerance
import Round2rDerivativeRows

noncomputable section
open scoped BigOperators
namespace HopfSpec.MixedReport
open Metric LeftArc.WeightedBatch

/-- Trade endpoint precision against the remaining contraction budget in the
    same physical matching problem. The parameter s scales all sixteen radii. -/
theorem orbit_from_scaled_jumps
    (reports : ∀ j : Fin 164, centerAt (batchIndex 43 (by decide) j) ∧
      derivativeAt (batchIndex 43 (by decide) j))
    {s α β : ℝ} (hs : 1≤s)
    (ends : ∀ j k, |physicalEndpoints (fourArc j) (nodes 0 (fourArc j).castSucc) k-
      nodes 0 (fourArc j).succ k-(LastRow.mid j k : ℝ)| ≤ s*(1/10^20))
    (hb : 0≤β) (room : s*(3/1000)+(α+β)<409927979/10^9)
    (frozen : ∀ q : Row, ∑ j : Row, |fullTrialDefect (Pi.single j 1) q| ≤ α)
    (variation : ∀ z∈closedBall (0:RowArray) 1, ∀ q : Row, fourAbsRow z q≤β) :
    HasMatchedOrbit := by
  have ha : 0≤α := (Finset.sum_nonneg (fun _ _ => abs_nonneg _)).trans (frozen 0)
  exact orbit_of_budgets reports (add_nonneg ha hb)
    (LastRow.scaled_center_norm physicalEndpoints (nodes 0) hs ends LastRow.every_row)
    (frozen_row_norm frozen) (fun _ hx _ hy => four_secant_of_rows hb variation hx hy) room
end HopfSpec.MixedReport
