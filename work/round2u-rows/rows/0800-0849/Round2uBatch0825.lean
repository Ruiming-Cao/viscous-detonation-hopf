import Round2uBatch0825P0
import Round2uBatch0825P1
import Round2uBatch0825P2
import Round2uBatch0825P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0825S0N1536 : Budget r0825Packed 825 r0825Den 0 1536 1324 := @join r0825Packed 825 r0825Den 0 768 768 48 1276 r0825Part0 r0825Part1
private theorem r0825S1536N1172 : Budget r0825Packed 825 r0825Den 1536 1172 1427 := @join r0825Packed 825 r0825Den 1536 768 404 1402 25 r0825Part2 r0825Part3
private theorem r0825S0N2708 : Budget r0825Packed 825 r0825Den 0 2708 2751 := @join r0825Packed 825 r0825Den 0 1536 1172 1324 1427 r0825S0N1536 r0825S1536N1172
theorem r0825 : (∑ j : Row, |coeff 825 j|) ≤ 8/10^11 :=
  close_row 825 (p:=r0825Packed) (d:=r0825Den) (b:=2751) r0825Bits r0825Scale (by decide) r0825S0N2708
#print axioms r0825
end HopfSpec.MixedReport.FrozenRows.RowBatch
