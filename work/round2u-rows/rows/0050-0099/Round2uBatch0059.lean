import Round2uBatch0059P0
import Round2uBatch0059P1
import Round2uBatch0059P2
import Round2uBatch0059P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0059S0N1536 : Budget r0059Packed 59 r0059Den 0 1536 1450 := @join r0059Packed 59 r0059Den 0 768 768 714 736 r0059Part0 r0059Part1
private theorem r0059S1536N1172 : Budget r0059Packed 59 r0059Den 1536 1172 769 := @join r0059Packed 59 r0059Den 1536 768 404 744 25 r0059Part2 r0059Part3
private theorem r0059S0N2708 : Budget r0059Packed 59 r0059Den 0 2708 2219 := @join r0059Packed 59 r0059Den 0 1536 1172 1450 769 r0059S0N1536 r0059S1536N1172
theorem r0059 : (∑ j : Row, |coeff 59 j|) ≤ 8/10^11 :=
  close_row 59 (p:=r0059Packed) (d:=r0059Den) (b:=2219) r0059Bits r0059Scale (by decide) r0059S0N2708
#print axioms r0059
end HopfSpec.MixedReport.FrozenRows.RowBatch
