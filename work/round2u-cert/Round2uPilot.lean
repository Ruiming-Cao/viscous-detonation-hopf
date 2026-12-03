import Round2uEntryCaps

namespace HopfSpec.MixedReport.FrozenRows
open LeftArc.WeightedBatch
set_option maxRecDepth 64000
set_option maxHeartbeats 0
/-- Check the four components on both sides of the segment-family interfaces
    in the externally identified worst row; the endpoints cover both boundaries. -/
def interfaceNode : Fin 12 → Fin 677 := ![0,1,351,352,415,416,463,464,671,672,675,676]
theorem interface_caps : ∀ i : Fin 12, ∀ k : Fin 4,
    Cap 2706 (nodeRow (interfaceNode i) k) := by decide +kernel
#print axioms interface_caps
end HopfSpec.MixedReport.FrozenRows
