import Round2uBatch0640P0
import Round2uBatch0640P1
import Round2uBatch0640P2
import Round2uBatch0640P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0640S0N1536 : Budget r0640Packed 640 r0640Den 0 1536 716 := @join r0640Packed 640 r0640Den 0 768 768 135 581 r0640Part0 r0640Part1
private theorem r0640S1536N1172 : Budget r0640Packed 640 r0640Den 1536 1172 614 := @join r0640Packed 640 r0640Den 1536 768 404 589 25 r0640Part2 r0640Part3
private theorem r0640S0N2708 : Budget r0640Packed 640 r0640Den 0 2708 1330 := @join r0640Packed 640 r0640Den 0 1536 1172 716 614 r0640S0N1536 r0640S1536N1172
theorem r0640 : (∑ j : Row, |coeff 640 j|) ≤ 8/10^11 :=
  close_row 640 (p:=r0640Packed) (d:=r0640Den) (b:=1330) r0640Bits r0640Scale (by decide) r0640S0N2708
#print axioms r0640
end HopfSpec.MixedReport.FrozenRows.RowBatch
