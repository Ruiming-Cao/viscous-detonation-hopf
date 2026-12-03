import Round2uWorstRow
import Round2uFrozenBridge


noncomputable section
open scoped BigOperators
namespace HopfSpec.MixedReport.FrozenRows
open LeftArc.WeightedBatch Set Metric

private theorem lift_range (q : Row) {l u : ℚ}
    (h : l < (∑ j : Row, |coeff q j|) ∧ (∑ j : Row, |coeff q j|) < u) :
    (l:ℝ) < (∑ j : Row, |fullTrialDefect (Pi.single j 1) q|) ∧
      (∑ j : Row, |fullTrialDefect (Pi.single j 1) q|) < (u:ℝ) := by
  simp only [fullTrialDefect_single]
  constructor
  · exact_mod_cast h.1
  · exact_mod_cast h.2

theorem physical_row2706 :
    (75131794371646:ℝ)/10^24 < ∑ j : Row, |fullTrialDefect (Pi.single j 1) 2706| ∧
    (∑ j : Row, |fullTrialDefect (Pi.single j 1) 2706|) < 75131794371647/10^24 := by
  simpa only [Rat.cast_div,Rat.cast_ofNat,Rat.cast_pow] using lift_range 2706 RowKernel.sum2706_bounds

theorem alpha_floor {α : ℝ}
    (rows : ∀ q : Row, (∑ j : Row, |fullTrialDefect (Pi.single j 1) q|) ≤ α) :
    75131794371646/10^24 < α :=
  physical_row2706.1.trans_le (rows 2706)

#print axioms physical_row2706
#print axioms alpha_floor
end HopfSpec.MixedReport.FrozenRows
