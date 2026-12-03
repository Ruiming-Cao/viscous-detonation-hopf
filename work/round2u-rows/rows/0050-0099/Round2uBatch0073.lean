import Round2uBatch0073P0
import Round2uBatch0073P1
import Round2uBatch0073P2
import Round2uBatch0073P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0073S0N1536 : Budget r0073Packed 73 r0073Den 0 1536 2491 := @join r0073Packed 73 r0073Den 0 768 768 1161 1330 r0073Part0 r0073Part1
private theorem r0073S1536N1172 : Budget r0073Packed 73 r0073Den 1536 1172 1447 := @join r0073Packed 73 r0073Den 1536 768 404 1422 25 r0073Part2 r0073Part3
private theorem r0073S0N2708 : Budget r0073Packed 73 r0073Den 0 2708 3938 := @join r0073Packed 73 r0073Den 0 1536 1172 2491 1447 r0073S0N1536 r0073S1536N1172
theorem r0073 : (∑ j : Row, |coeff 73 j|) ≤ 8/10^11 :=
  close_row 73 (p:=r0073Packed) (d:=r0073Den) (b:=3938) r0073Bits r0073Scale (by decide) r0073S0N2708
#print axioms r0073
end HopfSpec.MixedReport.FrozenRows.RowBatch
