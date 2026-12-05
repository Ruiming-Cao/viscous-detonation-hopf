import Round2uBatch1092P0
import Round2uBatch1092P1
import Round2uBatch1092P2
import Round2uBatch1092P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1092S0N1536 : Budget r1092Packed 1092 r1092Den 0 1536 414 := @join r1092Packed 1092 r1092Den 0 768 768 48 366 r1092Part0 r1092Part1
private theorem r1092S1536N1172 : Budget r1092Packed 1092 r1092Den 1536 1172 630 := @join r1092Packed 1092 r1092Den 1536 768 404 605 25 r1092Part2 r1092Part3
private theorem r1092S0N2708 : Budget r1092Packed 1092 r1092Den 0 2708 1044 := @join r1092Packed 1092 r1092Den 0 1536 1172 414 630 r1092S0N1536 r1092S1536N1172
theorem r1092 : (∑ j : Row, |coeff 1092 j|) ≤ 8/10^11 :=
  close_row 1092 (p:=r1092Packed) (d:=r1092Den) (b:=1044) r1092Bits r1092Scale (by decide) r1092S0N2708
#print axioms r1092
end HopfSpec.MixedReport.FrozenRows.RowBatch
