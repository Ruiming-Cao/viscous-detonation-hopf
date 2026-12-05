import Round2uBatch1394P0
import Round2uBatch1394P1
import Round2uBatch1394P2
import Round2uBatch1394P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1394S0N1536 : Budget r1394Packed 1394 r1394Den 0 1536 534 := @join r1394Packed 1394 r1394Den 0 768 768 48 486 r1394Part0 r1394Part1
private theorem r1394S1536N1172 : Budget r1394Packed 1394 r1394Den 1536 1172 2279 := @join r1394Packed 1394 r1394Den 1536 768 404 2254 25 r1394Part2 r1394Part3
private theorem r1394S0N2708 : Budget r1394Packed 1394 r1394Den 0 2708 2813 := @join r1394Packed 1394 r1394Den 0 1536 1172 534 2279 r1394S0N1536 r1394S1536N1172
theorem r1394 : (∑ j : Row, |coeff 1394 j|) ≤ 8/10^11 :=
  close_row 1394 (p:=r1394Packed) (d:=r1394Den) (b:=2813) r1394Bits r1394Scale (by decide) r1394S0N2708
#print axioms r1394
end HopfSpec.MixedReport.FrozenRows.RowBatch
