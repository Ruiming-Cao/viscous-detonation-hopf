import Round2uBatch1098P0
import Round2uBatch1098P1
import Round2uBatch1098P2
import Round2uBatch1098P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1098S0N1536 : Budget r1098Packed 1098 r1098Den 0 1536 1397 := @join r1098Packed 1098 r1098Den 0 768 768 48 1349 r1098Part0 r1098Part1
private theorem r1098S1536N1172 : Budget r1098Packed 1098 r1098Den 1536 1172 2307 := @join r1098Packed 1098 r1098Den 1536 768 404 2281 26 r1098Part2 r1098Part3
private theorem r1098S0N2708 : Budget r1098Packed 1098 r1098Den 0 2708 3704 := @join r1098Packed 1098 r1098Den 0 1536 1172 1397 2307 r1098S0N1536 r1098S1536N1172
theorem r1098 : (∑ j : Row, |coeff 1098 j|) ≤ 8/10^11 :=
  close_row 1098 (p:=r1098Packed) (d:=r1098Den) (b:=3704) r1098Bits r1098Scale (by decide) r1098S0N2708
#print axioms r1098
end HopfSpec.MixedReport.FrozenRows.RowBatch
