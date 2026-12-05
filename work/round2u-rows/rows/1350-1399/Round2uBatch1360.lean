import Round2uBatch1360P0
import Round2uBatch1360P1
import Round2uBatch1360P2
import Round2uBatch1360P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1360S0N1536 : Budget r1360Packed 1360 r1360Den 0 1536 239 := @join r1360Packed 1360 r1360Den 0 768 768 48 191 r1360Part0 r1360Part1
private theorem r1360S1536N1172 : Budget r1360Packed 1360 r1360Den 1536 1172 605 := @join r1360Packed 1360 r1360Den 1536 768 404 580 25 r1360Part2 r1360Part3
private theorem r1360S0N2708 : Budget r1360Packed 1360 r1360Den 0 2708 844 := @join r1360Packed 1360 r1360Den 0 1536 1172 239 605 r1360S0N1536 r1360S1536N1172
theorem r1360 : (∑ j : Row, |coeff 1360 j|) ≤ 8/10^11 :=
  close_row 1360 (p:=r1360Packed) (d:=r1360Den) (b:=844) r1360Bits r1360Scale (by decide) r1360S0N2708
#print axioms r1360
end HopfSpec.MixedReport.FrozenRows.RowBatch
