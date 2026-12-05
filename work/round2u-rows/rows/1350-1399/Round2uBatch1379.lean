import Round2uBatch1379P0
import Round2uBatch1379P1
import Round2uBatch1379P2
import Round2uBatch1379P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1379S0N1536 : Budget r1379Packed 1379 r1379Den 0 1536 329 := @join r1379Packed 1379 r1379Den 0 768 768 48 281 r1379Part0 r1379Part1
private theorem r1379S1536N1172 : Budget r1379Packed 1379 r1379Den 1536 1172 802 := @join r1379Packed 1379 r1379Den 1536 768 404 777 25 r1379Part2 r1379Part3
private theorem r1379S0N2708 : Budget r1379Packed 1379 r1379Den 0 2708 1131 := @join r1379Packed 1379 r1379Den 0 1536 1172 329 802 r1379S0N1536 r1379S1536N1172
theorem r1379 : (∑ j : Row, |coeff 1379 j|) ≤ 8/10^11 :=
  close_row 1379 (p:=r1379Packed) (d:=r1379Den) (b:=1131) r1379Bits r1379Scale (by decide) r1379S0N2708
#print axioms r1379
end HopfSpec.MixedReport.FrozenRows.RowBatch
