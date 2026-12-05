import Round2uBatch0983P0
import Round2uBatch0983P1
import Round2uBatch0983P2
import Round2uBatch0983P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0983S0N1536 : Budget r0983Packed 983 r0983Den 0 1536 673 := @join r0983Packed 983 r0983Den 0 768 768 48 625 r0983Part0 r0983Part1
private theorem r0983S1536N1172 : Budget r0983Packed 983 r0983Den 1536 1172 756 := @join r0983Packed 983 r0983Den 1536 768 404 731 25 r0983Part2 r0983Part3
private theorem r0983S0N2708 : Budget r0983Packed 983 r0983Den 0 2708 1429 := @join r0983Packed 983 r0983Den 0 1536 1172 673 756 r0983S0N1536 r0983S1536N1172
theorem r0983 : (∑ j : Row, |coeff 983 j|) ≤ 8/10^11 :=
  close_row 983 (p:=r0983Packed) (d:=r0983Den) (b:=1429) r0983Bits r0983Scale (by decide) r0983S0N2708
#print axioms r0983
end HopfSpec.MixedReport.FrozenRows.RowBatch
