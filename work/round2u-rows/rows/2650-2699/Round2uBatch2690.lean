import Round2uBatch2690P0
import Round2uBatch2690P1
import Round2uBatch2690P2
import Round2uBatch2690P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2690S0N1536 : Budget r2690Packed 2690 r2690Den 0 1536 96 := @join r2690Packed 2690 r2690Den 0 768 768 48 48 r2690Part0 r2690Part1
private theorem r2690S1536N1172 : Budget r2690Packed 2690 r2690Den 1536 1172 2188 := @join r2690Packed 2690 r2690Den 1536 768 404 48 2140 r2690Part2 r2690Part3
private theorem r2690S0N2708 : Budget r2690Packed 2690 r2690Den 0 2708 2284 := @join r2690Packed 2690 r2690Den 0 1536 1172 96 2188 r2690S0N1536 r2690S1536N1172
theorem r2690 : (∑ j : Row, |coeff 2690 j|) ≤ 8/10^11 :=
  close_row 2690 (p:=r2690Packed) (d:=r2690Den) (b:=2284) r2690Bits r2690Scale (by decide) r2690S0N2708
#print axioms r2690
end HopfSpec.MixedReport.FrozenRows.RowBatch
