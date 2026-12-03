import Round2uBatch0481P0
import Round2uBatch0481P1
import Round2uBatch0481P2
import Round2uBatch0481P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0481S0N1536 : Budget r0481Packed 481 r0481Den 0 1536 1818 := @join r0481Packed 481 r0481Den 0 768 768 530 1288 r0481Part0 r0481Part1
private theorem r0481S1536N1172 : Budget r0481Packed 481 r0481Den 1536 1172 1363 := @join r0481Packed 481 r0481Den 1536 768 404 1338 25 r0481Part2 r0481Part3
private theorem r0481S0N2708 : Budget r0481Packed 481 r0481Den 0 2708 3181 := @join r0481Packed 481 r0481Den 0 1536 1172 1818 1363 r0481S0N1536 r0481S1536N1172
theorem r0481 : (∑ j : Row, |coeff 481 j|) ≤ 8/10^11 :=
  close_row 481 (p:=r0481Packed) (d:=r0481Den) (b:=3181) r0481Bits r0481Scale (by decide) r0481S0N2708
#print axioms r0481
end HopfSpec.MixedReport.FrozenRows.RowBatch
