import Round2uBatch0765P0
import Round2uBatch0765P1
import Round2uBatch0765P2
import Round2uBatch0765P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0765S0N1536 : Budget r0765Packed 765 r0765Den 0 1536 1471 := @join r0765Packed 765 r0765Den 0 768 768 63 1408 r0765Part0 r0765Part1
private theorem r0765S1536N1172 : Budget r0765Packed 765 r0765Den 1536 1172 1422 := @join r0765Packed 765 r0765Den 1536 768 404 1397 25 r0765Part2 r0765Part3
private theorem r0765S0N2708 : Budget r0765Packed 765 r0765Den 0 2708 2893 := @join r0765Packed 765 r0765Den 0 1536 1172 1471 1422 r0765S0N1536 r0765S1536N1172
theorem r0765 : (∑ j : Row, |coeff 765 j|) ≤ 8/10^11 :=
  close_row 765 (p:=r0765Packed) (d:=r0765Den) (b:=2893) r0765Bits r0765Scale (by decide) r0765S0N2708
#print axioms r0765
end HopfSpec.MixedReport.FrozenRows.RowBatch
