import Round2uBatch1529P0
import Round2uBatch1529P1
import Round2uBatch1529P2
import Round2uBatch1529P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1529S0N1536 : Budget r1529Packed 1529 r1529Den 0 1536 120 := @join r1529Packed 1529 r1529Den 0 768 768 48 72 r1529Part0 r1529Part1
private theorem r1529S1536N1172 : Budget r1529Packed 1529 r1529Den 1536 1172 1396 := @join r1529Packed 1529 r1529Den 1536 768 404 1371 25 r1529Part2 r1529Part3
private theorem r1529S0N2708 : Budget r1529Packed 1529 r1529Den 0 2708 1516 := @join r1529Packed 1529 r1529Den 0 1536 1172 120 1396 r1529S0N1536 r1529S1536N1172
theorem r1529 : (∑ j : Row, |coeff 1529 j|) ≤ 8/10^11 :=
  close_row 1529 (p:=r1529Packed) (d:=r1529Den) (b:=1516) r1529Bits r1529Scale (by decide) r1529S0N2708
#print axioms r1529
end HopfSpec.MixedReport.FrozenRows.RowBatch
