import Round2uBatch1073P0
import Round2uBatch1073P1
import Round2uBatch1073P2
import Round2uBatch1073P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1073S0N1536 : Budget r1073Packed 1073 r1073Den 0 1536 897 := @join r1073Packed 1073 r1073Den 0 768 768 48 849 r1073Part0 r1073Part1
private theorem r1073S1536N1172 : Budget r1073Packed 1073 r1073Den 1536 1172 1279 := @join r1073Packed 1073 r1073Den 1536 768 404 1254 25 r1073Part2 r1073Part3
private theorem r1073S0N2708 : Budget r1073Packed 1073 r1073Den 0 2708 2176 := @join r1073Packed 1073 r1073Den 0 1536 1172 897 1279 r1073S0N1536 r1073S1536N1172
theorem r1073 : (∑ j : Row, |coeff 1073 j|) ≤ 8/10^11 :=
  close_row 1073 (p:=r1073Packed) (d:=r1073Den) (b:=2176) r1073Bits r1073Scale (by decide) r1073S0N2708
#print axioms r1073
end HopfSpec.MixedReport.FrozenRows.RowBatch
