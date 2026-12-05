import Round2uBatch0932P0
import Round2uBatch0932P1
import Round2uBatch0932P2
import Round2uBatch0932P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0932S0N1536 : Budget r0932Packed 932 r0932Den 0 1536 525 := @join r0932Packed 932 r0932Den 0 768 768 48 477 r0932Part0 r0932Part1
private theorem r0932S1536N1172 : Budget r0932Packed 932 r0932Den 1536 1172 626 := @join r0932Packed 932 r0932Den 1536 768 404 601 25 r0932Part2 r0932Part3
private theorem r0932S0N2708 : Budget r0932Packed 932 r0932Den 0 2708 1151 := @join r0932Packed 932 r0932Den 0 1536 1172 525 626 r0932S0N1536 r0932S1536N1172
theorem r0932 : (∑ j : Row, |coeff 932 j|) ≤ 8/10^11 :=
  close_row 932 (p:=r0932Packed) (d:=r0932Den) (b:=1151) r0932Bits r0932Scale (by decide) r0932S0N2708
#print axioms r0932
end HopfSpec.MixedReport.FrozenRows.RowBatch
