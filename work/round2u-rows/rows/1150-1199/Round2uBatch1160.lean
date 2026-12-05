import Round2uBatch1160P0
import Round2uBatch1160P1
import Round2uBatch1160P2
import Round2uBatch1160P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1160S0N1536 : Budget r1160Packed 1160 r1160Den 0 1536 387 := @join r1160Packed 1160 r1160Den 0 768 768 48 339 r1160Part0 r1160Part1
private theorem r1160S1536N1172 : Budget r1160Packed 1160 r1160Den 1536 1172 628 := @join r1160Packed 1160 r1160Den 1536 768 404 603 25 r1160Part2 r1160Part3
private theorem r1160S0N2708 : Budget r1160Packed 1160 r1160Den 0 2708 1015 := @join r1160Packed 1160 r1160Den 0 1536 1172 387 628 r1160S0N1536 r1160S1536N1172
theorem r1160 : (∑ j : Row, |coeff 1160 j|) ≤ 8/10^11 :=
  close_row 1160 (p:=r1160Packed) (d:=r1160Den) (b:=1015) r1160Bits r1160Scale (by decide) r1160S0N2708
#print axioms r1160
end HopfSpec.MixedReport.FrozenRows.RowBatch
