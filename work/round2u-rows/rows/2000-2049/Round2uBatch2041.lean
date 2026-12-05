import Round2uBatch2041P0
import Round2uBatch2041P1
import Round2uBatch2041P2
import Round2uBatch2041P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2041S0N1536 : Budget r2041Packed 2041 r2041Den 0 1536 96 := @join r2041Packed 2041 r2041Den 0 768 768 48 48 r2041Part0 r2041Part1
private theorem r2041S1536N1172 : Budget r2041Packed 2041 r2041Den 1536 1172 422 := @join r2041Packed 2041 r2041Den 1536 768 404 397 25 r2041Part2 r2041Part3
private theorem r2041S0N2708 : Budget r2041Packed 2041 r2041Den 0 2708 518 := @join r2041Packed 2041 r2041Den 0 1536 1172 96 422 r2041S0N1536 r2041S1536N1172
theorem r2041 : (∑ j : Row, |coeff 2041 j|) ≤ 8/10^11 :=
  close_row 2041 (p:=r2041Packed) (d:=r2041Den) (b:=518) r2041Bits r2041Scale (by decide) r2041S0N2708
#print axioms r2041
end HopfSpec.MixedReport.FrozenRows.RowBatch
