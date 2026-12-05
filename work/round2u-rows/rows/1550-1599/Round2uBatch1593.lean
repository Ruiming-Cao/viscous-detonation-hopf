import Round2uBatch1593P0
import Round2uBatch1593P1
import Round2uBatch1593P2
import Round2uBatch1593P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1593S0N1536 : Budget r1593Packed 1593 r1593Den 0 1536 96 := @join r1593Packed 1593 r1593Den 0 768 768 48 48 r1593Part0 r1593Part1
private theorem r1593S1536N1172 : Budget r1593Packed 1593 r1593Den 1536 1172 1243 := @join r1593Packed 1593 r1593Den 1536 768 404 1218 25 r1593Part2 r1593Part3
private theorem r1593S0N2708 : Budget r1593Packed 1593 r1593Den 0 2708 1339 := @join r1593Packed 1593 r1593Den 0 1536 1172 96 1243 r1593S0N1536 r1593S1536N1172
theorem r1593 : (∑ j : Row, |coeff 1593 j|) ≤ 8/10^11 :=
  close_row 1593 (p:=r1593Packed) (d:=r1593Den) (b:=1339) r1593Bits r1593Scale (by decide) r1593S0N2708
#print axioms r1593
end HopfSpec.MixedReport.FrozenRows.RowBatch
