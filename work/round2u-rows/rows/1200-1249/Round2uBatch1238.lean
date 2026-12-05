import Round2uBatch1238P0
import Round2uBatch1238P1
import Round2uBatch1238P2
import Round2uBatch1238P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1238S0N1536 : Budget r1238Packed 1238 r1238Den 0 1536 1076 := @join r1238Packed 1238 r1238Den 0 768 768 48 1028 r1238Part0 r1238Part1
private theorem r1238S1536N1172 : Budget r1238Packed 1238 r1238Den 1536 1172 2173 := @join r1238Packed 1238 r1238Den 1536 768 404 2147 26 r1238Part2 r1238Part3
private theorem r1238S0N2708 : Budget r1238Packed 1238 r1238Den 0 2708 3249 := @join r1238Packed 1238 r1238Den 0 1536 1172 1076 2173 r1238S0N1536 r1238S1536N1172
theorem r1238 : (∑ j : Row, |coeff 1238 j|) ≤ 8/10^11 :=
  close_row 1238 (p:=r1238Packed) (d:=r1238Den) (b:=3249) r1238Bits r1238Scale (by decide) r1238S0N2708
#print axioms r1238
end HopfSpec.MixedReport.FrozenRows.RowBatch
