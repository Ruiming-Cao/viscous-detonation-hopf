import Round2uBatch1118P0
import Round2uBatch1118P1
import Round2uBatch1118P2
import Round2uBatch1118P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1118S0N1536 : Budget r1118Packed 1118 r1118Den 0 1536 1477 := @join r1118Packed 1118 r1118Den 0 768 768 48 1429 r1118Part0 r1118Part1
private theorem r1118S1536N1172 : Budget r1118Packed 1118 r1118Den 1536 1172 2301 := @join r1118Packed 1118 r1118Den 1536 768 404 2276 25 r1118Part2 r1118Part3
private theorem r1118S0N2708 : Budget r1118Packed 1118 r1118Den 0 2708 3778 := @join r1118Packed 1118 r1118Den 0 1536 1172 1477 2301 r1118S0N1536 r1118S1536N1172
theorem r1118 : (∑ j : Row, |coeff 1118 j|) ≤ 8/10^11 :=
  close_row 1118 (p:=r1118Packed) (d:=r1118Den) (b:=3778) r1118Bits r1118Scale (by decide) r1118S0N2708
#print axioms r1118
end HopfSpec.MixedReport.FrozenRows.RowBatch
