import Round2uBatch0592P0
import Round2uBatch0592P1
import Round2uBatch0592P2
import Round2uBatch0592P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0592S0N1536 : Budget r0592Packed 592 r0592Den 0 1536 736 := @join r0592Packed 592 r0592Den 0 768 768 167 569 r0592Part0 r0592Part1
private theorem r0592S1536N1172 : Budget r0592Packed 592 r0592Den 1536 1172 610 := @join r0592Packed 592 r0592Den 1536 768 404 585 25 r0592Part2 r0592Part3
private theorem r0592S0N2708 : Budget r0592Packed 592 r0592Den 0 2708 1346 := @join r0592Packed 592 r0592Den 0 1536 1172 736 610 r0592S0N1536 r0592S1536N1172
theorem r0592 : (∑ j : Row, |coeff 592 j|) ≤ 8/10^11 :=
  close_row 592 (p:=r0592Packed) (d:=r0592Den) (b:=1346) r0592Bits r0592Scale (by decide) r0592S0N2708
#print axioms r0592
end HopfSpec.MixedReport.FrozenRows.RowBatch
