import Round2uBatch0127P0
import Round2uBatch0127P1
import Round2uBatch0127P2
import Round2uBatch0127P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0127S0N1536 : Budget r0127Packed 127 r0127Den 0 1536 1446 := @join r0127Packed 127 r0127Den 0 768 768 654 792 r0127Part0 r0127Part1
private theorem r0127S1536N1172 : Budget r0127Packed 127 r0127Den 1536 1172 838 := @join r0127Packed 127 r0127Den 1536 768 404 813 25 r0127Part2 r0127Part3
private theorem r0127S0N2708 : Budget r0127Packed 127 r0127Den 0 2708 2284 := @join r0127Packed 127 r0127Den 0 1536 1172 1446 838 r0127S0N1536 r0127S1536N1172
theorem r0127 : (∑ j : Row, |coeff 127 j|) ≤ 8/10^11 :=
  close_row 127 (p:=r0127Packed) (d:=r0127Den) (b:=2284) r0127Bits r0127Scale (by decide) r0127S0N2708
#print axioms r0127
end HopfSpec.MixedReport.FrozenRows.RowBatch
