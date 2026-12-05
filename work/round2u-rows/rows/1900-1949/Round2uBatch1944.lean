import Round2uBatch1944P0
import Round2uBatch1944P1
import Round2uBatch1944P2
import Round2uBatch1944P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1944S0N1536 : Budget r1944Packed 1944 r1944Den 0 1536 96 := @join r1944Packed 1944 r1944Den 0 768 768 48 48 r1944Part0 r1944Part1
private theorem r1944S1536N1172 : Budget r1944Packed 1944 r1944Den 1536 1172 285 := @join r1944Packed 1944 r1944Den 1536 768 404 260 25 r1944Part2 r1944Part3
private theorem r1944S0N2708 : Budget r1944Packed 1944 r1944Den 0 2708 381 := @join r1944Packed 1944 r1944Den 0 1536 1172 96 285 r1944S0N1536 r1944S1536N1172
theorem r1944 : (∑ j : Row, |coeff 1944 j|) ≤ 8/10^11 :=
  close_row 1944 (p:=r1944Packed) (d:=r1944Den) (b:=381) r1944Bits r1944Scale (by decide) r1944S0N2708
#print axioms r1944
end HopfSpec.MixedReport.FrozenRows.RowBatch
