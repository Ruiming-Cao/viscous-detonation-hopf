import Round2uBatch0202P0
import Round2uBatch0202P1
import Round2uBatch0202P2
import Round2uBatch0202P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0202S0N1536 : Budget r0202Packed 202 r0202Den 0 1536 3903 := @join r0202Packed 202 r0202Den 0 768 768 1765 2138 r0202Part0 r0202Part1
private theorem r0202S1536N1172 : Budget r0202Packed 202 r0202Den 1536 1172 2345 := @join r0202Packed 202 r0202Den 1536 768 404 2318 27 r0202Part2 r0202Part3
private theorem r0202S0N2708 : Budget r0202Packed 202 r0202Den 0 2708 6248 := @join r0202Packed 202 r0202Den 0 1536 1172 3903 2345 r0202S0N1536 r0202S1536N1172
theorem r0202 : (∑ j : Row, |coeff 202 j|) ≤ 8/10^11 :=
  close_row 202 (p:=r0202Packed) (d:=r0202Den) (b:=6248) r0202Bits r0202Scale (by decide) r0202S0N2708
#print axioms r0202
end HopfSpec.MixedReport.FrozenRows.RowBatch
