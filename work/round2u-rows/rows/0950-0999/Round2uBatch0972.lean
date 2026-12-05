import Round2uBatch0972P0
import Round2uBatch0972P1
import Round2uBatch0972P2
import Round2uBatch0972P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0972S0N1536 : Budget r0972Packed 972 r0972Den 0 1536 482 := @join r0972Packed 972 r0972Den 0 768 768 48 434 r0972Part0 r0972Part1
private theorem r0972S1536N1172 : Budget r0972Packed 972 r0972Den 1536 1172 592 := @join r0972Packed 972 r0972Den 1536 768 404 567 25 r0972Part2 r0972Part3
private theorem r0972S0N2708 : Budget r0972Packed 972 r0972Den 0 2708 1074 := @join r0972Packed 972 r0972Den 0 1536 1172 482 592 r0972S0N1536 r0972S1536N1172
theorem r0972 : (∑ j : Row, |coeff 972 j|) ≤ 8/10^11 :=
  close_row 972 (p:=r0972Packed) (d:=r0972Den) (b:=1074) r0972Bits r0972Scale (by decide) r0972S0N2708
#print axioms r0972
end HopfSpec.MixedReport.FrozenRows.RowBatch
