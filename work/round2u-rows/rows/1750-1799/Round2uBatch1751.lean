import Round2uBatch1751P0
import Round2uBatch1751P1
import Round2uBatch1751P2
import Round2uBatch1751P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1751S0N1536 : Budget r1751Packed 1751 r1751Den 0 1536 96 := @join r1751Packed 1751 r1751Den 0 768 768 48 48 r1751Part0 r1751Part1
private theorem r1751S1536N1172 : Budget r1751Packed 1751 r1751Den 1536 1172 599 := @join r1751Packed 1751 r1751Den 1536 768 404 574 25 r1751Part2 r1751Part3
private theorem r1751S0N2708 : Budget r1751Packed 1751 r1751Den 0 2708 695 := @join r1751Packed 1751 r1751Den 0 1536 1172 96 599 r1751S0N1536 r1751S1536N1172
theorem r1751 : (∑ j : Row, |coeff 1751 j|) ≤ 8/10^11 :=
  close_row 1751 (p:=r1751Packed) (d:=r1751Den) (b:=695) r1751Bits r1751Scale (by decide) r1751S0N2708
#print axioms r1751
end HopfSpec.MixedReport.FrozenRows.RowBatch
