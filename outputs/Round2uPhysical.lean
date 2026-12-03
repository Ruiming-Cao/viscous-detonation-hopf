import Round2tPhysical
import Round2uFrozenBridge
import Round2uWorstColumn
import Round2uInteger

noncomputable section
namespace HopfSpec.MixedReport
open Set Metric LeftArc.WeightedBatch FrozenRows

/-- A particular coordinate of the action on a unit input already exceeds this threshold. -/
theorem frozen_coordinate_lower :
    (44:ℝ)/10^12 < |fullTrialDefect (Pi.single (2703:Row) 1) 2706| := by
  rw [fullTrialDefect_single]
  have h : ((44/10^12:ℚ):ℝ)<((|coeff 2706 2703|:ℚ):ℝ) := Rat.cast_lt.mpr required_precision.1
  push_cast at h
  exact h

theorem frozen_alpha_lower {α : ℝ}
    (rows : ∀ q : Row, ∑ j : Row, |fullTrialDefect (Pi.single j 1) q| ≤ α) :
    44/10^12 < α := by
  apply frozen_coordinate_lower.trans_le
  apply le_trans _ (rows 2706)
  exact Finset.single_le_sum (f := fun j : Row => |fullTrialDefect (Pi.single j 1) 2706|)
    (fun j _ => abs_nonneg _) (Finset.mem_univ (2703:Row))

theorem orbit_from_rational_rows
    (reports : ∀ j : Fin 164, centerAt (batchIndex 43 (by decide) j) ∧
      derivativeAt (batchIndex 43 (by decide) j))
    {α : ℚ} {β : ℝ} (hb : 0≤β) (room : (α:ℝ)+β<109927979/10^9)
    (rows : ∀ q : Row, ∑ j : Row, |coeff q j| ≤ α)
    (variation : ∀ z∈closedBall (0:RowArray) 1, ∀ q : Row, fourAbsRow z q≤β) :
    HasMatchedOrbit := by
  apply orbit_from_linear_bounds reports hb room _ variation
  intro q
  simp only [fullTrialDefect_single]
  exact_mod_cast rows q

theorem orbit_from_integer_rows
    (reports : ∀ j : Fin 164, centerAt (batchIndex 43 (by decide) j) ∧
      derivativeAt (batchIndex 43 (by decide) j))
    {β : ℝ} (hb : 0≤β) (room : 8/10^11+β<109927979/10^9)
    (checks : ∀ q : Row, (∑ j : Row, |IntCheck.numerator q j|)*10^11 ≤ 8*IntCheck.denominator q)
    (variation : ∀ z∈closedBall (0:RowArray) 1, ∀ q : Row, fourAbsRow z q≤β) :
    HasMatchedOrbit := by
  apply orbit_from_rational_rows reports (α:=(8/10^11:ℚ)) hb _ _ variation
  · push_cast
    exact room
  · exact fun q => IntCheck.row_of_ticks q (checks q)

#print axioms frozen_coordinate_lower
#print axioms frozen_alpha_lower
#print axioms orbit_from_rational_rows
#print axioms orbit_from_integer_rows
end HopfSpec.MixedReport
