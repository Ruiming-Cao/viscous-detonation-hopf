import Round2uBatch0092P0
import Round2uBatch0092P1
import Round2uBatch0092P2
import Round2uBatch0092P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0092S0N1536 : Budget r0092Packed 92 r0092Den 0 1536 1055 := @join r0092Packed 92 r0092Den 0 768 768 484 571 r0092Part0 r0092Part1
private theorem r0092S1536N1172 : Budget r0092Packed 92 r0092Den 1536 1172 576 := @join r0092Packed 92 r0092Den 1536 768 404 551 25 r0092Part2 r0092Part3
private theorem r0092S0N2708 : Budget r0092Packed 92 r0092Den 0 2708 1631 := @join r0092Packed 92 r0092Den 0 1536 1172 1055 576 r0092S0N1536 r0092S1536N1172
theorem r0092 : (∑ j : Row, |coeff 92 j|) ≤ 8/10^11 :=
  close_row 92 (p:=r0092Packed) (d:=r0092Den) (b:=1631) r0092Bits r0092Scale (by decide) r0092S0N2708
#print axioms r0092
end HopfSpec.MixedReport.FrozenRows.RowBatch
