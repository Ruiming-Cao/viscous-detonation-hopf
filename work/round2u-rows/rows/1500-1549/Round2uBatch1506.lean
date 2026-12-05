import Round2uBatch1506P0
import Round2uBatch1506P1
import Round2uBatch1506P2
import Round2uBatch1506P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1506S0N1536 : Budget r1506Packed 1506 r1506Den 0 1536 207 := @join r1506Packed 1506 r1506Den 0 768 768 48 159 r1506Part0 r1506Part1
private theorem r1506S1536N1172 : Budget r1506Packed 1506 r1506Den 1536 1172 2420 := @join r1506Packed 1506 r1506Den 1536 768 404 2394 26 r1506Part2 r1506Part3
private theorem r1506S0N2708 : Budget r1506Packed 1506 r1506Den 0 2708 2627 := @join r1506Packed 1506 r1506Den 0 1536 1172 207 2420 r1506S0N1536 r1506S1536N1172
theorem r1506 : (∑ j : Row, |coeff 1506 j|) ≤ 8/10^11 :=
  close_row 1506 (p:=r1506Packed) (d:=r1506Den) (b:=2627) r1506Bits r1506Scale (by decide) r1506S0N2708
#print axioms r1506
end HopfSpec.MixedReport.FrozenRows.RowBatch
