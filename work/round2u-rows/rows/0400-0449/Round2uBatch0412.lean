import Round2uBatch0412P0
import Round2uBatch0412P1
import Round2uBatch0412P2
import Round2uBatch0412P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0412S0N1536 : Budget r0412Packed 412 r0412Den 0 1536 875 := @join r0412Packed 412 r0412Den 0 768 768 285 590 r0412Part0 r0412Part1
private theorem r0412S1536N1172 : Budget r0412Packed 412 r0412Den 1536 1172 633 := @join r0412Packed 412 r0412Den 1536 768 404 608 25 r0412Part2 r0412Part3
private theorem r0412S0N2708 : Budget r0412Packed 412 r0412Den 0 2708 1508 := @join r0412Packed 412 r0412Den 0 1536 1172 875 633 r0412S0N1536 r0412S1536N1172
theorem r0412 : (∑ j : Row, |coeff 412 j|) ≤ 8/10^11 :=
  close_row 412 (p:=r0412Packed) (d:=r0412Den) (b:=1508) r0412Bits r0412Scale (by decide) r0412S0N2708
#print axioms r0412
end HopfSpec.MixedReport.FrozenRows.RowBatch
