import Round2uBatch1520P0
import Round2uBatch1520P1
import Round2uBatch1520P2
import Round2uBatch1520P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1520S0N1536 : Budget r1520Packed 1520 r1520Den 0 1536 115 := @join r1520Packed 1520 r1520Den 0 768 768 48 67 r1520Part0 r1520Part1
private theorem r1520S1536N1172 : Budget r1520Packed 1520 r1520Den 1536 1172 589 := @join r1520Packed 1520 r1520Den 1536 768 404 564 25 r1520Part2 r1520Part3
private theorem r1520S0N2708 : Budget r1520Packed 1520 r1520Den 0 2708 704 := @join r1520Packed 1520 r1520Den 0 1536 1172 115 589 r1520S0N1536 r1520S1536N1172
theorem r1520 : (∑ j : Row, |coeff 1520 j|) ≤ 8/10^11 :=
  close_row 1520 (p:=r1520Packed) (d:=r1520Den) (b:=704) r1520Bits r1520Scale (by decide) r1520S0N2708
#print axioms r1520
end HopfSpec.MixedReport.FrozenRows.RowBatch
