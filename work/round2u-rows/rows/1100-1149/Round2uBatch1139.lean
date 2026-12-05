import Round2uBatch1139P0
import Round2uBatch1139P1
import Round2uBatch1139P2
import Round2uBatch1139P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1139S0N1536 : Budget r1139Packed 1139 r1139Den 0 1536 548 := @join r1139Packed 1139 r1139Den 0 768 768 48 500 r1139Part0 r1139Part1
private theorem r1139S1536N1172 : Budget r1139Packed 1139 r1139Den 1536 1172 791 := @join r1139Packed 1139 r1139Den 1536 768 404 766 25 r1139Part2 r1139Part3
private theorem r1139S0N2708 : Budget r1139Packed 1139 r1139Den 0 2708 1339 := @join r1139Packed 1139 r1139Den 0 1536 1172 548 791 r1139S0N1536 r1139S1536N1172
theorem r1139 : (∑ j : Row, |coeff 1139 j|) ≤ 8/10^11 :=
  close_row 1139 (p:=r1139Packed) (d:=r1139Den) (b:=1339) r1139Bits r1139Scale (by decide) r1139S0N2708
#print axioms r1139
end HopfSpec.MixedReport.FrozenRows.RowBatch
