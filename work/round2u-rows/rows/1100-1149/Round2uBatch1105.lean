import Round2uBatch1105P0
import Round2uBatch1105P1
import Round2uBatch1105P2
import Round2uBatch1105P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1105S0N1536 : Budget r1105Packed 1105 r1105Den 0 1536 887 := @join r1105Packed 1105 r1105Den 0 768 768 48 839 r1105Part0 r1105Part1
private theorem r1105S1536N1172 : Budget r1105Packed 1105 r1105Den 1536 1172 1415 := @join r1105Packed 1105 r1105Den 1536 768 404 1390 25 r1105Part2 r1105Part3
private theorem r1105S0N2708 : Budget r1105Packed 1105 r1105Den 0 2708 2302 := @join r1105Packed 1105 r1105Den 0 1536 1172 887 1415 r1105S0N1536 r1105S1536N1172
theorem r1105 : (∑ j : Row, |coeff 1105 j|) ≤ 8/10^11 :=
  close_row 1105 (p:=r1105Packed) (d:=r1105Den) (b:=2302) r1105Bits r1105Scale (by decide) r1105S0N2708
#print axioms r1105
end HopfSpec.MixedReport.FrozenRows.RowBatch
