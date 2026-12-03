import Round2uBatch0633P0
import Round2uBatch0633P1
import Round2uBatch0633P2
import Round2uBatch0633P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0633S0N1536 : Budget r0633Packed 633 r0633Den 0 1536 1566 := @join r0633Packed 633 r0633Den 0 768 768 285 1281 r0633Part0 r0633Part1
private theorem r0633S1536N1172 : Budget r0633Packed 633 r0633Den 1536 1172 1387 := @join r0633Packed 633 r0633Den 1536 768 404 1362 25 r0633Part2 r0633Part3
private theorem r0633S0N2708 : Budget r0633Packed 633 r0633Den 0 2708 2953 := @join r0633Packed 633 r0633Den 0 1536 1172 1566 1387 r0633S0N1536 r0633S1536N1172
theorem r0633 : (∑ j : Row, |coeff 633 j|) ≤ 8/10^11 :=
  close_row 633 (p:=r0633Packed) (d:=r0633Den) (b:=2953) r0633Bits r0633Scale (by decide) r0633S0N2708
#print axioms r0633
end HopfSpec.MixedReport.FrozenRows.RowBatch
