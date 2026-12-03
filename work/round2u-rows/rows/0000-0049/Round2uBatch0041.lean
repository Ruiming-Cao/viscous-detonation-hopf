import Round2uBatch0041P0
import Round2uBatch0041P1
import Round2uBatch0041P2
import Round2uBatch0041P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0041S0N1536 : Budget r0041Packed 41 r0041Den 0 1536 2541 := @join r0041Packed 41 r0041Den 0 768 768 1204 1337 r0041Part0 r0041Part1
private theorem r0041S1536N1172 : Budget r0041Packed 41 r0041Den 1536 1172 1348 := @join r0041Packed 41 r0041Den 1536 768 404 1323 25 r0041Part2 r0041Part3
private theorem r0041S0N2708 : Budget r0041Packed 41 r0041Den 0 2708 3889 := @join r0041Packed 41 r0041Den 0 1536 1172 2541 1348 r0041S0N1536 r0041S1536N1172
theorem r0041 : (∑ j : Row, |coeff 41 j|) ≤ 8/10^11 :=
  close_row 41 (p:=r0041Packed) (d:=r0041Den) (b:=3889) r0041Bits r0041Scale (by decide) r0041S0N2708
#print axioms r0041
end HopfSpec.MixedReport.FrozenRows.RowBatch
