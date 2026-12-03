import Round2wBudget
import Round2wFirstOffsets
import Round2vArcPhysical
import Round2tPhysical

noncomputable section
open Set Metric
namespace HopfSpec.MixedReport.FourGain
open LeftArc.WeightedBatch

theorem four_jacobians (z : RowArray) (hz : z∈closedBall 0 1) (i k l : Fin 4) :
    |entryError z i k l| ≤ provedTol i :=
  four_jacobians_of_offsets HotPoly.FirstOffsets.panel HotPoly.FirstOffsets.certificate z hz i k l

theorem variation_rows (z : RowArray) (hz : z∈closedBall 0 1) (q : Row) :
    fourAbsRow z q ≤ 67602548/10^9 :=
  variation_of_offsets HotPoly.FirstOffsets.panel HotPoly.FirstOffsets.certificate z hz q

theorem orbit_from_queues
    (reports : ∀ j : Fin 164, centerAt (batchIndex 43 (by decide) j) ∧ derivativeAt (batchIndex 43 (by decide) j))
    (rows : ∀ q : Row, q≠0 → q≠1 → q≠2706 → (∑ j : Row, |FrozenRows.coeff q j|)≤8/10^11) :
    HasMatchedOrbit :=
  FrozenRows.orbit_from_remaining_rows reports (β:=67602548/10^9) (by norm_num) (by norm_num) rows variation_rows

set_option maxRecDepth 12000 in
theorem orbit_from_relaxed_rows
    (reports : ∀ j : Fin 164, centerAt (batchIndex 43 (by decide) j) ∧ derivativeAt (batchIndex 43 (by decide) j))
    (rows : ∀ q : Row, (∑ j : Row, |FrozenRows.coeff q j|)≤1/25) : HasMatchedOrbit := by
  apply orbit_from_linear_bounds reports (α:=1/25) (β:=67602548/10^9) (by norm_num) (by norm_num) _ variation_rows
  intro q
  calc _ = ∑ j : Row, |(FrozenRows.coeff q j : ℝ)| := Finset.sum_congr rfl (fun j _ => congrArg (fun x : ℝ => |x|) (FrozenRows.fullTrialDefect_single q j))
       _ ≤ ((1/25 : ℚ):ℝ) := by exact_mod_cast rows q
       _ = _ := by norm_num

#print axioms variation_rows
#print axioms orbit_from_queues
#print axioms orbit_from_relaxed_rows
end HopfSpec.MixedReport.FourGain


