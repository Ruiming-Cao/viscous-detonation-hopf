import Round2uBatch0336P0
import Round2uBatch0336P1
import Round2uBatch0336P2
import Round2uBatch0336P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0336S0N1536 : Budget r0336Packed 336 r0336Den 0 1536 879 := @join r0336Packed 336 r0336Den 0 768 768 330 549 r0336Part0 r0336Part1
private theorem r0336S1536N1172 : Budget r0336Packed 336 r0336Den 1536 1172 565 := @join r0336Packed 336 r0336Den 1536 768 404 540 25 r0336Part2 r0336Part3
private theorem r0336S0N2708 : Budget r0336Packed 336 r0336Den 0 2708 1444 := @join r0336Packed 336 r0336Den 0 1536 1172 879 565 r0336S0N1536 r0336S1536N1172
theorem r0336 : (∑ j : Row, |coeff 336 j|) ≤ 8/10^11 :=
  close_row 336 (p:=r0336Packed) (d:=r0336Den) (b:=1444) r0336Bits r0336Scale (by decide) r0336S0N2708
#print axioms r0336
end HopfSpec.MixedReport.FrozenRows.RowBatch
