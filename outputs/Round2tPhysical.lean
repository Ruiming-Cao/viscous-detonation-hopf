import Round2tPanels
import Round2sPhysical

noncomputable section
namespace HopfSpec.MixedReport
open Set Metric LeftArc.WeightedBatch

/-- All sixteen endpoint components are now enclosed at the frozen entrance centers. -/
theorem last_four_jumps (j k : Fin 4) :
    |physicalEndpoints (fourArc j) (nodes 0 (fourArc j).castSucc) k-
      nodes 0 (fourArc j).succ k-(LastRow.mid j k:ℝ)| ≤ 1/10^18 := by
  refine Fin.cases (HotPoly.first_panel_jump k) (fun i => (last_three_jumps i k).trans ?_) j
  norm_num

/-- The terminal center calculation has no remaining numerical hypotheses. -/
theorem orbit_from_linear_bounds
    (reports : ∀ j : Fin 164, centerAt (batchIndex 43 (by decide) j) ∧
      derivativeAt (batchIndex 43 (by decide) j))
    {α β : ℝ} (hb : 0≤β) (room : α+β<109927979/10^9)
    (frozen : ∀ q : Row, ∑ j : Row, |fullTrialDefect (Pi.single j 1) q| ≤ α)
    (variation : ∀ z∈closedBall (0:RowArray) 1, ∀ q : Row, fourAbsRow z q≤β) :
    HasMatchedOrbit := by
  apply orbit_from_scaled_jumps reports (s:=100) (by norm_num) _ hb _ frozen variation
  · intro j k
    exact (last_four_jumps j k).trans (by norm_num)
  · linarith only [room]

#print axioms last_four_jumps
#print axioms orbit_from_linear_bounds
end HopfSpec.MixedReport
