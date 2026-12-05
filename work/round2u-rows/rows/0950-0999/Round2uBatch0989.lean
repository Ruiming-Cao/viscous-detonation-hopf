import Round2uBatch0989P0
import Round2uBatch0989P1
import Round2uBatch0989P2
import Round2uBatch0989P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0989S0N1536 : Budget r0989Packed 989 r0989Den 0 1536 1079 := @join r0989Packed 989 r0989Den 0 768 768 48 1031 r0989Part0 r0989Part1
private theorem r0989S1536N1172 : Budget r0989Packed 989 r0989Den 1536 1172 1419 := @join r0989Packed 989 r0989Den 1536 768 404 1394 25 r0989Part2 r0989Part3
private theorem r0989S0N2708 : Budget r0989Packed 989 r0989Den 0 2708 2498 := @join r0989Packed 989 r0989Den 0 1536 1172 1079 1419 r0989S0N1536 r0989S1536N1172
theorem r0989 : (∑ j : Row, |coeff 989 j|) ≤ 8/10^11 :=
  close_row 989 (p:=r0989Packed) (d:=r0989Den) (b:=2498) r0989Bits r0989Scale (by decide) r0989S0N2708
#print axioms r0989
end HopfSpec.MixedReport.FrozenRows.RowBatch
