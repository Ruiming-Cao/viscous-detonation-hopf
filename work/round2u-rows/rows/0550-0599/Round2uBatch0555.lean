import Round2uBatch0555P0
import Round2uBatch0555P1
import Round2uBatch0555P2
import Round2uBatch0555P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0555S0N1536 : Budget r0555Packed 555 r0555Den 0 1536 1052 := @join r0555Packed 555 r0555Den 0 768 768 278 774 r0555Part0 r0555Part1
private theorem r0555S1536N1172 : Budget r0555Packed 555 r0555Den 1536 1172 813 := @join r0555Packed 555 r0555Den 1536 768 404 788 25 r0555Part2 r0555Part3
private theorem r0555S0N2708 : Budget r0555Packed 555 r0555Den 0 2708 1865 := @join r0555Packed 555 r0555Den 0 1536 1172 1052 813 r0555S0N1536 r0555S1536N1172
theorem r0555 : (∑ j : Row, |coeff 555 j|) ≤ 8/10^11 :=
  close_row 555 (p:=r0555Packed) (d:=r0555Den) (b:=1865) r0555Bits r0555Scale (by decide) r0555S0N2708
#print axioms r0555
end HopfSpec.MixedReport.FrozenRows.RowBatch
