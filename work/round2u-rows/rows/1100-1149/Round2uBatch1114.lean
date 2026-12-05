import Round2uBatch1114P0
import Round2uBatch1114P1
import Round2uBatch1114P2
import Round2uBatch1114P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1114S0N1536 : Budget r1114Packed 1114 r1114Den 0 1536 1397 := @join r1114Packed 1114 r1114Den 0 768 768 48 1349 r1114Part0 r1114Part1
private theorem r1114S1536N1172 : Budget r1114Packed 1114 r1114Den 1536 1172 2255 := @join r1114Packed 1114 r1114Den 1536 768 404 2229 26 r1114Part2 r1114Part3
private theorem r1114S0N2708 : Budget r1114Packed 1114 r1114Den 0 2708 3652 := @join r1114Packed 1114 r1114Den 0 1536 1172 1397 2255 r1114S0N1536 r1114S1536N1172
theorem r1114 : (∑ j : Row, |coeff 1114 j|) ≤ 8/10^11 :=
  close_row 1114 (p:=r1114Packed) (d:=r1114Den) (b:=3652) r1114Bits r1114Scale (by decide) r1114S0N2708
#print axioms r1114
end HopfSpec.MixedReport.FrozenRows.RowBatch
