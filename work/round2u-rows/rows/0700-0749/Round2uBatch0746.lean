import Round2uBatch0746P0
import Round2uBatch0746P1
import Round2uBatch0746P2
import Round2uBatch0746P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0746S0N1536 : Budget r0746Packed 746 r0746Den 0 1536 2426 := @join r0746Packed 746 r0746Den 0 768 768 156 2270 r0746Part0 r0746Part1
private theorem r0746S1536N1172 : Budget r0746Packed 746 r0746Den 1536 1172 2230 := @join r0746Packed 746 r0746Den 1536 768 404 2204 26 r0746Part2 r0746Part3
private theorem r0746S0N2708 : Budget r0746Packed 746 r0746Den 0 2708 4656 := @join r0746Packed 746 r0746Den 0 1536 1172 2426 2230 r0746S0N1536 r0746S1536N1172
theorem r0746 : (∑ j : Row, |coeff 746 j|) ≤ 8/10^11 :=
  close_row 746 (p:=r0746Packed) (d:=r0746Den) (b:=4656) r0746Bits r0746Scale (by decide) r0746S0N2708
#print axioms r0746
end HopfSpec.MixedReport.FrozenRows.RowBatch
