import Round2uBatch0613P0
import Round2uBatch0613P1
import Round2uBatch0613P2
import Round2uBatch0613P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0613S0N1536 : Budget r0613Packed 613 r0613Den 0 1536 1643 := @join r0613Packed 613 r0613Den 0 768 768 327 1316 r0613Part0 r0613Part1
private theorem r0613S1536N1172 : Budget r0613Packed 613 r0613Den 1536 1172 1404 := @join r0613Packed 613 r0613Den 1536 768 404 1379 25 r0613Part2 r0613Part3
private theorem r0613S0N2708 : Budget r0613Packed 613 r0613Den 0 2708 3047 := @join r0613Packed 613 r0613Den 0 1536 1172 1643 1404 r0613S0N1536 r0613S1536N1172
theorem r0613 : (∑ j : Row, |coeff 613 j|) ≤ 8/10^11 :=
  close_row 613 (p:=r0613Packed) (d:=r0613Den) (b:=3047) r0613Bits r0613Scale (by decide) r0613S0N2708
#print axioms r0613
end HopfSpec.MixedReport.FrozenRows.RowBatch
