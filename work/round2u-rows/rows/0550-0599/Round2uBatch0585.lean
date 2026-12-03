import Round2uBatch0585P0
import Round2uBatch0585P1
import Round2uBatch0585P2
import Round2uBatch0585P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0585S0N1536 : Budget r0585Packed 585 r0585Den 0 1536 1694 := @join r0585Packed 585 r0585Den 0 768 768 367 1327 r0585Part0 r0585Part1
private theorem r0585S1536N1172 : Budget r0585Packed 585 r0585Den 1536 1172 1361 := @join r0585Packed 585 r0585Den 1536 768 404 1336 25 r0585Part2 r0585Part3
private theorem r0585S0N2708 : Budget r0585Packed 585 r0585Den 0 2708 3055 := @join r0585Packed 585 r0585Den 0 1536 1172 1694 1361 r0585S0N1536 r0585S1536N1172
theorem r0585 : (∑ j : Row, |coeff 585 j|) ≤ 8/10^11 :=
  close_row 585 (p:=r0585Packed) (d:=r0585Den) (b:=3055) r0585Bits r0585Scale (by decide) r0585S0N2708
#print axioms r0585
end HopfSpec.MixedReport.FrozenRows.RowBatch
