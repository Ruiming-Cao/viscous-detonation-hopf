import Round2uBatch1604P0
import Round2uBatch1604P1
import Round2uBatch1604P2
import Round2uBatch1604P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1604S0N1536 : Budget r1604Packed 1604 r1604Den 0 1536 96 := @join r1604Packed 1604 r1604Den 0 768 768 48 48 r1604Part0 r1604Part1
private theorem r1604S1536N1172 : Budget r1604Packed 1604 r1604Den 1536 1172 571 := @join r1604Packed 1604 r1604Den 1536 768 404 546 25 r1604Part2 r1604Part3
private theorem r1604S0N2708 : Budget r1604Packed 1604 r1604Den 0 2708 667 := @join r1604Packed 1604 r1604Den 0 1536 1172 96 571 r1604S0N1536 r1604S1536N1172
theorem r1604 : (∑ j : Row, |coeff 1604 j|) ≤ 8/10^11 :=
  close_row 1604 (p:=r1604Packed) (d:=r1604Den) (b:=667) r1604Bits r1604Scale (by decide) r1604S0N2708
#print axioms r1604
end HopfSpec.MixedReport.FrozenRows.RowBatch
