import Round2uBatch1922P0
import Round2uBatch1922P1
import Round2uBatch1922P2
import Round2uBatch1922P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1922S0N1536 : Budget r1922Packed 1922 r1922Den 0 1536 96 := @join r1922Packed 1922 r1922Den 0 768 768 48 48 r1922Part0 r1922Part1
private theorem r1922S1536N1172 : Budget r1922Packed 1922 r1922Den 1536 1172 1139 := @join r1922Packed 1922 r1922Den 1536 768 404 1113 26 r1922Part2 r1922Part3
private theorem r1922S0N2708 : Budget r1922Packed 1922 r1922Den 0 2708 1235 := @join r1922Packed 1922 r1922Den 0 1536 1172 96 1139 r1922S0N1536 r1922S1536N1172
theorem r1922 : (∑ j : Row, |coeff 1922 j|) ≤ 8/10^11 :=
  close_row 1922 (p:=r1922Packed) (d:=r1922Den) (b:=1235) r1922Bits r1922Scale (by decide) r1922S0N2708
#print axioms r1922
end HopfSpec.MixedReport.FrozenRows.RowBatch
