import Round2uBatch0597P0
import Round2uBatch0597P1
import Round2uBatch0597P2
import Round2uBatch0597P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0597S0N1536 : Budget r0597Packed 597 r0597Den 0 1536 1730 := @join r0597Packed 597 r0597Den 0 768 768 357 1373 r0597Part0 r0597Part1
private theorem r0597S1536N1172 : Budget r0597Packed 597 r0597Den 1536 1172 1426 := @join r0597Packed 597 r0597Den 1536 768 404 1401 25 r0597Part2 r0597Part3
private theorem r0597S0N2708 : Budget r0597Packed 597 r0597Den 0 2708 3156 := @join r0597Packed 597 r0597Den 0 1536 1172 1730 1426 r0597S0N1536 r0597S1536N1172
theorem r0597 : (∑ j : Row, |coeff 597 j|) ≤ 8/10^11 :=
  close_row 597 (p:=r0597Packed) (d:=r0597Den) (b:=3156) r0597Bits r0597Scale (by decide) r0597S0N2708
#print axioms r0597
end HopfSpec.MixedReport.FrozenRows.RowBatch
