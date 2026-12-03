import Round2uBatch0204P0
import Round2uBatch0204P1
import Round2uBatch0204P2
import Round2uBatch0204P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0204S0N1536 : Budget r0204Packed 204 r0204Den 0 1536 965 := @join r0204Packed 204 r0204Den 0 768 768 412 553 r0204Part0 r0204Part1
private theorem r0204S1536N1172 : Budget r0204Packed 204 r0204Den 1536 1172 637 := @join r0204Packed 204 r0204Den 1536 768 404 612 25 r0204Part2 r0204Part3
private theorem r0204S0N2708 : Budget r0204Packed 204 r0204Den 0 2708 1602 := @join r0204Packed 204 r0204Den 0 1536 1172 965 637 r0204S0N1536 r0204S1536N1172
theorem r0204 : (∑ j : Row, |coeff 204 j|) ≤ 8/10^11 :=
  close_row 204 (p:=r0204Packed) (d:=r0204Den) (b:=1602) r0204Bits r0204Scale (by decide) r0204S0N2708
#print axioms r0204
end HopfSpec.MixedReport.FrozenRows.RowBatch
