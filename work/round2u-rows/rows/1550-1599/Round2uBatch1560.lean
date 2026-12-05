import Round2uBatch1560P0
import Round2uBatch1560P1
import Round2uBatch1560P2
import Round2uBatch1560P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1560S0N1536 : Budget r1560Packed 1560 r1560Den 0 1536 96 := @join r1560Packed 1560 r1560Den 0 768 768 48 48 r1560Part0 r1560Part1
private theorem r1560S1536N1172 : Budget r1560Packed 1560 r1560Den 1536 1172 581 := @join r1560Packed 1560 r1560Den 1536 768 404 556 25 r1560Part2 r1560Part3
private theorem r1560S0N2708 : Budget r1560Packed 1560 r1560Den 0 2708 677 := @join r1560Packed 1560 r1560Den 0 1536 1172 96 581 r1560S0N1536 r1560S1536N1172
theorem r1560 : (∑ j : Row, |coeff 1560 j|) ≤ 8/10^11 :=
  close_row 1560 (p:=r1560Packed) (d:=r1560Den) (b:=677) r1560Bits r1560Scale (by decide) r1560S0N2708
#print axioms r1560
end HopfSpec.MixedReport.FrozenRows.RowBatch
