import Round2uBatch0913P0
import Round2uBatch0913P1
import Round2uBatch0913P2
import Round2uBatch0913P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0913S0N1536 : Budget r0913Packed 913 r0913Den 0 1536 1174 := @join r0913Packed 913 r0913Den 0 768 768 48 1126 r0913Part0 r0913Part1
private theorem r0913S1536N1172 : Budget r0913Packed 913 r0913Den 1536 1172 1372 := @join r0913Packed 913 r0913Den 1536 768 404 1347 25 r0913Part2 r0913Part3
private theorem r0913S0N2708 : Budget r0913Packed 913 r0913Den 0 2708 2546 := @join r0913Packed 913 r0913Den 0 1536 1172 1174 1372 r0913S0N1536 r0913S1536N1172
theorem r0913 : (∑ j : Row, |coeff 913 j|) ≤ 8/10^11 :=
  close_row 913 (p:=r0913Packed) (d:=r0913Den) (b:=2546) r0913Bits r0913Scale (by decide) r0913S0N2708
#print axioms r0913
end HopfSpec.MixedReport.FrozenRows.RowBatch
