import Round2uBatch1710P0
import Round2uBatch1710P1
import Round2uBatch1710P2
import Round2uBatch1710P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1710S0N1536 : Budget r1710Packed 1710 r1710Den 0 1536 96 := @join r1710Packed 1710 r1710Den 0 768 768 48 48 r1710Part0 r1710Part1
private theorem r1710S1536N1172 : Budget r1710Packed 1710 r1710Den 1536 1172 1798 := @join r1710Packed 1710 r1710Den 1536 768 404 1773 25 r1710Part2 r1710Part3
private theorem r1710S0N2708 : Budget r1710Packed 1710 r1710Den 0 2708 1894 := @join r1710Packed 1710 r1710Den 0 1536 1172 96 1798 r1710S0N1536 r1710S1536N1172
theorem r1710 : (∑ j : Row, |coeff 1710 j|) ≤ 8/10^11 :=
  close_row 1710 (p:=r1710Packed) (d:=r1710Den) (b:=1894) r1710Bits r1710Scale (by decide) r1710S0N2708
#print axioms r1710
end HopfSpec.MixedReport.FrozenRows.RowBatch
