import Round2uBatch1412P0
import Round2uBatch1412P1
import Round2uBatch1412P2
import Round2uBatch1412P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1412S0N1536 : Budget r1412Packed 1412 r1412Den 0 1536 191 := @join r1412Packed 1412 r1412Den 0 768 768 48 143 r1412Part0 r1412Part1
private theorem r1412S1536N1172 : Budget r1412Packed 1412 r1412Den 1536 1172 617 := @join r1412Packed 1412 r1412Den 1536 768 404 592 25 r1412Part2 r1412Part3
private theorem r1412S0N2708 : Budget r1412Packed 1412 r1412Den 0 2708 808 := @join r1412Packed 1412 r1412Den 0 1536 1172 191 617 r1412S0N1536 r1412S1536N1172
theorem r1412 : (∑ j : Row, |coeff 1412 j|) ≤ 8/10^11 :=
  close_row 1412 (p:=r1412Packed) (d:=r1412Den) (b:=808) r1412Bits r1412Scale (by decide) r1412S0N2708
#print axioms r1412
end HopfSpec.MixedReport.FrozenRows.RowBatch
