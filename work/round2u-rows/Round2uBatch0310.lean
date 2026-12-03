import Round2uBatch0310P0
import Round2uBatch0310P1
import Round2uBatch0310P2
import Round2uBatch0310P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0310S0N1536 : Budget r0310Packed 310 r0310Den 0 1536 3688 := @join r0310Packed 310 r0310Den 0 768 768 1391 2297 r0310Part0 r0310Part1
private theorem r0310S1536N1172 : Budget r0310Packed 310 r0310Den 1536 1172 2265 := @join r0310Packed 310 r0310Den 1536 768 404 2240 25 r0310Part2 r0310Part3
private theorem r0310S0N2708 : Budget r0310Packed 310 r0310Den 0 2708 5953 := @join r0310Packed 310 r0310Den 0 1536 1172 3688 2265 r0310S0N1536 r0310S1536N1172
theorem r0310 : (∑ j : Row, |coeff 310 j|) ≤ 8/10^11 :=
  close_row 310 (p:=r0310Packed) (d:=r0310Den) (b:=5953) r0310Bits r0310Scale (by decide) r0310S0N2708
#print axioms r0310
end HopfSpec.MixedReport.FrozenRows.RowBatch
