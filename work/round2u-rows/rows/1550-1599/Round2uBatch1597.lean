import Round2uBatch1597P0
import Round2uBatch1597P1
import Round2uBatch1597P2
import Round2uBatch1597P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1597S0N1536 : Budget r1597Packed 1597 r1597Den 0 1536 96 := @join r1597Packed 1597 r1597Den 0 768 768 48 48 r1597Part0 r1597Part1
private theorem r1597S1536N1172 : Budget r1597Packed 1597 r1597Den 1536 1172 1239 := @join r1597Packed 1597 r1597Den 1536 768 404 1214 25 r1597Part2 r1597Part3
private theorem r1597S0N2708 : Budget r1597Packed 1597 r1597Den 0 2708 1335 := @join r1597Packed 1597 r1597Den 0 1536 1172 96 1239 r1597S0N1536 r1597S1536N1172
theorem r1597 : (∑ j : Row, |coeff 1597 j|) ≤ 8/10^11 :=
  close_row 1597 (p:=r1597Packed) (d:=r1597Den) (b:=1335) r1597Bits r1597Scale (by decide) r1597S0N2708
#print axioms r1597
end HopfSpec.MixedReport.FrozenRows.RowBatch
