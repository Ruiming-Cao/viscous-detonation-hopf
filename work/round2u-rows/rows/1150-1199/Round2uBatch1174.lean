import Round2uBatch1174P0
import Round2uBatch1174P1
import Round2uBatch1174P2
import Round2uBatch1174P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1174S0N1536 : Budget r1174Packed 1174 r1174Den 0 1536 1388 := @join r1174Packed 1174 r1174Den 0 768 768 48 1340 r1174Part0 r1174Part1
private theorem r1174S1536N1172 : Budget r1174Packed 1174 r1174Den 1536 1172 2297 := @join r1174Packed 1174 r1174Den 1536 768 404 2271 26 r1174Part2 r1174Part3
private theorem r1174S0N2708 : Budget r1174Packed 1174 r1174Den 0 2708 3685 := @join r1174Packed 1174 r1174Den 0 1536 1172 1388 2297 r1174S0N1536 r1174S1536N1172
theorem r1174 : (∑ j : Row, |coeff 1174 j|) ≤ 8/10^11 :=
  close_row 1174 (p:=r1174Packed) (d:=r1174Den) (b:=3685) r1174Bits r1174Scale (by decide) r1174S0N2708
#print axioms r1174
end HopfSpec.MixedReport.FrozenRows.RowBatch
