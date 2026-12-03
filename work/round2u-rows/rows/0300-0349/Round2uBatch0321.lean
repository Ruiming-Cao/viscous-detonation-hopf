import Round2uBatch0321P0
import Round2uBatch0321P1
import Round2uBatch0321P2
import Round2uBatch0321P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0321S0N1536 : Budget r0321Packed 321 r0321Den 0 1536 2087 := @join r0321Packed 321 r0321Den 0 768 768 769 1318 r0321Part0 r0321Part1
private theorem r0321S1536N1172 : Budget r0321Packed 321 r0321Den 1536 1172 1424 := @join r0321Packed 321 r0321Den 1536 768 404 1399 25 r0321Part2 r0321Part3
private theorem r0321S0N2708 : Budget r0321Packed 321 r0321Den 0 2708 3511 := @join r0321Packed 321 r0321Den 0 1536 1172 2087 1424 r0321S0N1536 r0321S1536N1172
theorem r0321 : (∑ j : Row, |coeff 321 j|) ≤ 8/10^11 :=
  close_row 321 (p:=r0321Packed) (d:=r0321Den) (b:=3511) r0321Bits r0321Scale (by decide) r0321S0N2708
#print axioms r0321
end HopfSpec.MixedReport.FrozenRows.RowBatch
