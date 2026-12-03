import Round2uBatch0744P0
import Round2uBatch0744P1
import Round2uBatch0744P2
import Round2uBatch0744P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0744S0N1536 : Budget r0744Packed 744 r0744Den 0 1536 643 := @join r0744Packed 744 r0744Den 0 768 768 73 570 r0744Part0 r0744Part1
private theorem r0744S1536N1172 : Budget r0744Packed 744 r0744Den 1536 1172 616 := @join r0744Packed 744 r0744Den 1536 768 404 591 25 r0744Part2 r0744Part3
private theorem r0744S0N2708 : Budget r0744Packed 744 r0744Den 0 2708 1259 := @join r0744Packed 744 r0744Den 0 1536 1172 643 616 r0744S0N1536 r0744S1536N1172
theorem r0744 : (∑ j : Row, |coeff 744 j|) ≤ 8/10^11 :=
  close_row 744 (p:=r0744Packed) (d:=r0744Den) (b:=1259) r0744Bits r0744Scale (by decide) r0744S0N2708
#print axioms r0744
end HopfSpec.MixedReport.FrozenRows.RowBatch
