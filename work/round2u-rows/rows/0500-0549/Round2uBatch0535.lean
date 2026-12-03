import Round2uBatch0535P0
import Round2uBatch0535P1
import Round2uBatch0535P2
import Round2uBatch0535P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0535S0N1536 : Budget r0535Packed 535 r0535Den 0 1536 1003 := @join r0535Packed 535 r0535Den 0 768 768 295 708 r0535Part0 r0535Part1
private theorem r0535S1536N1172 : Budget r0535Packed 535 r0535Den 1536 1172 781 := @join r0535Packed 535 r0535Den 1536 768 404 756 25 r0535Part2 r0535Part3
private theorem r0535S0N2708 : Budget r0535Packed 535 r0535Den 0 2708 1784 := @join r0535Packed 535 r0535Den 0 1536 1172 1003 781 r0535S0N1536 r0535S1536N1172
theorem r0535 : (∑ j : Row, |coeff 535 j|) ≤ 8/10^11 :=
  close_row 535 (p:=r0535Packed) (d:=r0535Den) (b:=1784) r0535Bits r0535Scale (by decide) r0535S0N2708
#print axioms r0535
end HopfSpec.MixedReport.FrozenRows.RowBatch
