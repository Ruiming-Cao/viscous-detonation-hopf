import Round2uBatch0160P0
import Round2uBatch0160P1
import Round2uBatch0160P2
import Round2uBatch0160P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0160S0N1536 : Budget r0160Packed 160 r0160Den 0 1536 1013 := @join r0160Packed 160 r0160Den 0 768 768 436 577 r0160Part0 r0160Part1
private theorem r0160S1536N1172 : Budget r0160Packed 160 r0160Den 1536 1172 641 := @join r0160Packed 160 r0160Den 1536 768 404 616 25 r0160Part2 r0160Part3
private theorem r0160S0N2708 : Budget r0160Packed 160 r0160Den 0 2708 1654 := @join r0160Packed 160 r0160Den 0 1536 1172 1013 641 r0160S0N1536 r0160S1536N1172
theorem r0160 : (∑ j : Row, |coeff 160 j|) ≤ 8/10^11 :=
  close_row 160 (p:=r0160Packed) (d:=r0160Den) (b:=1654) r0160Bits r0160Scale (by decide) r0160S0N2708
#print axioms r0160
end HopfSpec.MixedReport.FrozenRows.RowBatch
