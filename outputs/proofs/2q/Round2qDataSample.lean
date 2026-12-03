import Round2qDataLastRow

namespace HopfSpec.MixedReport.LastRow
open LeftArc.WeightedBatch

def good (q : Row) : Prop :=
  |midAction q - shiftAction q| + radius q < (3/1000 : ℚ)

instance (q : Row) : Decidable (good q) := inferInstanceAs (Decidable (_ < _))

set_option maxHeartbeats 0 in
set_option maxRecDepth 30000 in
theorem peak_small : good 2707 ∧ good 0 := by decide +kernel

#print axioms peak_small
end HopfSpec.MixedReport.LastRow

