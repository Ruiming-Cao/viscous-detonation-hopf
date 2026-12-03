import Round2uBatch0061P0
import Round2uBatch0061P1
import Round2uBatch0061P2
import Round2uBatch0061P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0061S0N1536 : Budget r0061Packed 61 r0061Den 0 1536 2474 := @join r0061Packed 61 r0061Den 0 768 768 1176 1298 r0061Part0 r0061Part1
private theorem r0061S1536N1172 : Budget r0061Packed 61 r0061Den 1536 1172 1482 := @join r0061Packed 61 r0061Den 1536 768 404 1457 25 r0061Part2 r0061Part3
private theorem r0061S0N2708 : Budget r0061Packed 61 r0061Den 0 2708 3956 := @join r0061Packed 61 r0061Den 0 1536 1172 2474 1482 r0061S0N1536 r0061S1536N1172
theorem r0061 : (∑ j : Row, |coeff 61 j|) ≤ 8/10^11 :=
  close_row 61 (p:=r0061Packed) (d:=r0061Den) (b:=3956) r0061Bits r0061Scale (by decide) r0061S0N2708
#print axioms r0061
end HopfSpec.MixedReport.FrozenRows.RowBatch
