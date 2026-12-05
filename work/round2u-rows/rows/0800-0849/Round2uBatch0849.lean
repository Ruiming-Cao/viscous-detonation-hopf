import Round2uBatch0849P0
import Round2uBatch0849P1
import Round2uBatch0849P2
import Round2uBatch0849P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0849S0N1536 : Budget r0849Packed 849 r0849Den 0 1536 1261 := @join r0849Packed 849 r0849Den 0 768 768 48 1213 r0849Part0 r0849Part1
private theorem r0849S1536N1172 : Budget r0849Packed 849 r0849Den 1536 1172 1351 := @join r0849Packed 849 r0849Den 1536 768 404 1326 25 r0849Part2 r0849Part3
private theorem r0849S0N2708 : Budget r0849Packed 849 r0849Den 0 2708 2612 := @join r0849Packed 849 r0849Den 0 1536 1172 1261 1351 r0849S0N1536 r0849S1536N1172
theorem r0849 : (∑ j : Row, |coeff 849 j|) ≤ 8/10^11 :=
  close_row 849 (p:=r0849Packed) (d:=r0849Den) (b:=2612) r0849Bits r0849Scale (by decide) r0849S0N2708
#print axioms r0849
end HopfSpec.MixedReport.FrozenRows.RowBatch
