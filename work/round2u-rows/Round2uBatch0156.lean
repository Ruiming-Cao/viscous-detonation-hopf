import Round2uBatch0156P0
import Round2uBatch0156P1
import Round2uBatch0156P2
import Round2uBatch0156P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0156S0N1536 : Budget r0156Packed 156 r0156Den 0 1536 1018 := @join r0156Packed 156 r0156Den 0 768 768 438 580 r0156Part0 r0156Part1
private theorem r0156S1536N1172 : Budget r0156Packed 156 r0156Den 1536 1172 594 := @join r0156Packed 156 r0156Den 1536 768 404 569 25 r0156Part2 r0156Part3
private theorem r0156S0N2708 : Budget r0156Packed 156 r0156Den 0 2708 1612 := @join r0156Packed 156 r0156Den 0 1536 1172 1018 594 r0156S0N1536 r0156S1536N1172
theorem r0156 : (∑ j : Row, |coeff 156 j|) ≤ 8/10^11 :=
  close_row 156 (p:=r0156Packed) (d:=r0156Den) (b:=1612) r0156Bits r0156Scale (by decide) r0156S0N2708
#print axioms r0156
end HopfSpec.MixedReport.FrozenRows.RowBatch
