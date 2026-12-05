import Round2uBatch1204P0
import Round2uBatch1204P1
import Round2uBatch1204P2
import Round2uBatch1204P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1204S0N1536 : Budget r1204Packed 1204 r1204Den 0 1536 354 := @join r1204Packed 1204 r1204Den 0 768 768 48 306 r1204Part0 r1204Part1
private theorem r1204S1536N1172 : Budget r1204Packed 1204 r1204Den 1536 1172 593 := @join r1204Packed 1204 r1204Den 1536 768 404 568 25 r1204Part2 r1204Part3
private theorem r1204S0N2708 : Budget r1204Packed 1204 r1204Den 0 2708 947 := @join r1204Packed 1204 r1204Den 0 1536 1172 354 593 r1204S0N1536 r1204S1536N1172
theorem r1204 : (∑ j : Row, |coeff 1204 j|) ≤ 8/10^11 :=
  close_row 1204 (p:=r1204Packed) (d:=r1204Den) (b:=947) r1204Bits r1204Scale (by decide) r1204S0N2708
#print axioms r1204
end HopfSpec.MixedReport.FrozenRows.RowBatch
