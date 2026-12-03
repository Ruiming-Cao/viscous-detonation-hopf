import Round2uBatch0193P0
import Round2uBatch0193P1
import Round2uBatch0193P2
import Round2uBatch0193P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0193S0N1536 : Budget r0193Packed 193 r0193Den 0 1536 2261 := @join r0193Packed 193 r0193Den 0 768 768 972 1289 r0193Part0 r0193Part1
private theorem r0193S1536N1172 : Budget r0193Packed 193 r0193Den 1536 1172 1409 := @join r0193Packed 193 r0193Den 1536 768 404 1384 25 r0193Part2 r0193Part3
private theorem r0193S0N2708 : Budget r0193Packed 193 r0193Den 0 2708 3670 := @join r0193Packed 193 r0193Den 0 1536 1172 2261 1409 r0193S0N1536 r0193S1536N1172
theorem r0193 : (∑ j : Row, |coeff 193 j|) ≤ 8/10^11 :=
  close_row 193 (p:=r0193Packed) (d:=r0193Den) (b:=3670) r0193Bits r0193Scale (by decide) r0193S0N2708
#print axioms r0193
end HopfSpec.MixedReport.FrozenRows.RowBatch
