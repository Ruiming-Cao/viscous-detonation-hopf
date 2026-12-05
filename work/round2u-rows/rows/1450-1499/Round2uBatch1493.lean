import Round2uBatch1493P0
import Round2uBatch1493P1
import Round2uBatch1493P2
import Round2uBatch1493P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1493S0N1536 : Budget r1493Packed 1493 r1493Den 0 1536 176 := @join r1493Packed 1493 r1493Den 0 768 768 48 128 r1493Part0 r1493Part1
private theorem r1493S1536N1172 : Budget r1493Packed 1493 r1493Den 1536 1172 1369 := @join r1493Packed 1493 r1493Den 1536 768 404 1344 25 r1493Part2 r1493Part3
private theorem r1493S0N2708 : Budget r1493Packed 1493 r1493Den 0 2708 1545 := @join r1493Packed 1493 r1493Den 0 1536 1172 176 1369 r1493S0N1536 r1493S1536N1172
theorem r1493 : (∑ j : Row, |coeff 1493 j|) ≤ 8/10^11 :=
  close_row 1493 (p:=r1493Packed) (d:=r1493Den) (b:=1545) r1493Bits r1493Scale (by decide) r1493S0N2708
#print axioms r1493
end HopfSpec.MixedReport.FrozenRows.RowBatch
