import Round2uBatch1202P0
import Round2uBatch1202P1
import Round2uBatch1202P2
import Round2uBatch1202P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1202S0N1536 : Budget r1202Packed 1202 r1202Den 0 1536 1232 := @join r1202Packed 1202 r1202Den 0 768 768 48 1184 r1202Part0 r1202Part1
private theorem r1202S1536N1172 : Budget r1202Packed 1202 r1202Den 1536 1172 2326 := @join r1202Packed 1202 r1202Den 1536 768 404 2301 25 r1202Part2 r1202Part3
private theorem r1202S0N2708 : Budget r1202Packed 1202 r1202Den 0 2708 3558 := @join r1202Packed 1202 r1202Den 0 1536 1172 1232 2326 r1202S0N1536 r1202S1536N1172
theorem r1202 : (∑ j : Row, |coeff 1202 j|) ≤ 8/10^11 :=
  close_row 1202 (p:=r1202Packed) (d:=r1202Den) (b:=3558) r1202Bits r1202Scale (by decide) r1202S0N2708
#print axioms r1202
end HopfSpec.MixedReport.FrozenRows.RowBatch
