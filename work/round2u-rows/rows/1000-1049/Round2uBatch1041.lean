import Round2uBatch1041P0
import Round2uBatch1041P1
import Round2uBatch1041P2
import Round2uBatch1041P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1041S0N1536 : Budget r1041Packed 1041 r1041Den 0 1536 976 := @join r1041Packed 1041 r1041Den 0 768 768 48 928 r1041Part0 r1041Part1
private theorem r1041S1536N1172 : Budget r1041Packed 1041 r1041Den 1536 1172 1381 := @join r1041Packed 1041 r1041Den 1536 768 404 1356 25 r1041Part2 r1041Part3
private theorem r1041S0N2708 : Budget r1041Packed 1041 r1041Den 0 2708 2357 := @join r1041Packed 1041 r1041Den 0 1536 1172 976 1381 r1041S0N1536 r1041S1536N1172
theorem r1041 : (∑ j : Row, |coeff 1041 j|) ≤ 8/10^11 :=
  close_row 1041 (p:=r1041Packed) (d:=r1041Den) (b:=2357) r1041Bits r1041Scale (by decide) r1041S0N2708
#print axioms r1041
end HopfSpec.MixedReport.FrozenRows.RowBatch
