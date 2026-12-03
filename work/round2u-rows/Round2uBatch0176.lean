import Round2uBatch0176P0
import Round2uBatch0176P1
import Round2uBatch0176P2
import Round2uBatch0176P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0176S0N1536 : Budget r0176Packed 176 r0176Den 0 1536 989 := @join r0176Packed 176 r0176Den 0 768 768 426 563 r0176Part0 r0176Part1
private theorem r0176S1536N1172 : Budget r0176Packed 176 r0176Den 1536 1172 629 := @join r0176Packed 176 r0176Den 1536 768 404 604 25 r0176Part2 r0176Part3
private theorem r0176S0N2708 : Budget r0176Packed 176 r0176Den 0 2708 1618 := @join r0176Packed 176 r0176Den 0 1536 1172 989 629 r0176S0N1536 r0176S1536N1172
theorem r0176 : (∑ j : Row, |coeff 176 j|) ≤ 8/10^11 :=
  close_row 176 (p:=r0176Packed) (d:=r0176Den) (b:=1618) r0176Bits r0176Scale (by decide) r0176S0N2708
#print axioms r0176
end HopfSpec.MixedReport.FrozenRows.RowBatch
