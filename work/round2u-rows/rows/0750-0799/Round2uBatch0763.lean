import Round2uBatch0763P0
import Round2uBatch0763P1
import Round2uBatch0763P2
import Round2uBatch0763P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0763S0N1536 : Budget r0763Packed 763 r0763Den 0 1536 859 := @join r0763Packed 763 r0763Den 0 768 768 100 759 r0763Part0 r0763Part1
private theorem r0763S1536N1172 : Budget r0763Packed 763 r0763Den 1536 1172 816 := @join r0763Packed 763 r0763Den 1536 768 404 791 25 r0763Part2 r0763Part3
private theorem r0763S0N2708 : Budget r0763Packed 763 r0763Den 0 2708 1675 := @join r0763Packed 763 r0763Den 0 1536 1172 859 816 r0763S0N1536 r0763S1536N1172
theorem r0763 : (∑ j : Row, |coeff 763 j|) ≤ 8/10^11 :=
  close_row 763 (p:=r0763Packed) (d:=r0763Den) (b:=1675) r0763Bits r0763Scale (by decide) r0763S0N2708
#print axioms r0763
end HopfSpec.MixedReport.FrozenRows.RowBatch
