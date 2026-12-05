import Round2uBatch1310P0
import Round2uBatch1310P1
import Round2uBatch1310P2
import Round2uBatch1310P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1310S0N1536 : Budget r1310Packed 1310 r1310Den 0 1536 830 := @join r1310Packed 1310 r1310Den 0 768 768 48 782 r1310Part0 r1310Part1
private theorem r1310S1536N1172 : Budget r1310Packed 1310 r1310Den 1536 1172 2363 := @join r1310Packed 1310 r1310Den 1536 768 404 2338 25 r1310Part2 r1310Part3
private theorem r1310S0N2708 : Budget r1310Packed 1310 r1310Den 0 2708 3193 := @join r1310Packed 1310 r1310Den 0 1536 1172 830 2363 r1310S0N1536 r1310S1536N1172
theorem r1310 : (∑ j : Row, |coeff 1310 j|) ≤ 8/10^11 :=
  close_row 1310 (p:=r1310Packed) (d:=r1310Den) (b:=3193) r1310Bits r1310Scale (by decide) r1310S0N2708
#print axioms r1310
end HopfSpec.MixedReport.FrozenRows.RowBatch
