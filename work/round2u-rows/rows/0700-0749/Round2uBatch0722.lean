import Round2uBatch0722P0
import Round2uBatch0722P1
import Round2uBatch0722P2
import Round2uBatch0722P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0722S0N1536 : Budget r0722Packed 722 r0722Den 0 1536 2422 := @join r0722Packed 722 r0722Den 0 768 768 216 2206 r0722Part0 r0722Part1
private theorem r0722S1536N1172 : Budget r0722Packed 722 r0722Den 1536 1172 2345 := @join r0722Packed 722 r0722Den 1536 768 404 2320 25 r0722Part2 r0722Part3
private theorem r0722S0N2708 : Budget r0722Packed 722 r0722Den 0 2708 4767 := @join r0722Packed 722 r0722Den 0 1536 1172 2422 2345 r0722S0N1536 r0722S1536N1172
theorem r0722 : (∑ j : Row, |coeff 722 j|) ≤ 8/10^11 :=
  close_row 722 (p:=r0722Packed) (d:=r0722Den) (b:=4767) r0722Bits r0722Scale (by decide) r0722S0N2708
#print axioms r0722
end HopfSpec.MixedReport.FrozenRows.RowBatch
