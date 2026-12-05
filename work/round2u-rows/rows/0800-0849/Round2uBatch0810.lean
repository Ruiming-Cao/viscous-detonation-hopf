import Round2uBatch0810P0
import Round2uBatch0810P1
import Round2uBatch0810P2
import Round2uBatch0810P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0810S0N1536 : Budget r0810Packed 810 r0810Den 0 1536 2376 := @join r0810Packed 810 r0810Den 0 768 768 48 2328 r0810Part0 r0810Part1
private theorem r0810S1536N1172 : Budget r0810Packed 810 r0810Den 1536 1172 2439 := @join r0810Packed 810 r0810Den 1536 768 404 2414 25 r0810Part2 r0810Part3
private theorem r0810S0N2708 : Budget r0810Packed 810 r0810Den 0 2708 4815 := @join r0810Packed 810 r0810Den 0 1536 1172 2376 2439 r0810S0N1536 r0810S1536N1172
theorem r0810 : (∑ j : Row, |coeff 810 j|) ≤ 8/10^11 :=
  close_row 810 (p:=r0810Packed) (d:=r0810Den) (b:=4815) r0810Bits r0810Scale (by decide) r0810S0N2708
#print axioms r0810
end HopfSpec.MixedReport.FrozenRows.RowBatch
