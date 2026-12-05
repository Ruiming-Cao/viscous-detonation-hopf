import Round2uBatch1773P0
import Round2uBatch1773P1
import Round2uBatch1773P2
import Round2uBatch1773P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1773S0N1536 : Budget r1773Packed 1773 r1773Den 0 1536 96 := @join r1773Packed 1773 r1773Den 0 768 768 48 48 r1773Part0 r1773Part1
private theorem r1773S1536N1172 : Budget r1773Packed 1773 r1773Den 1536 1172 906 := @join r1773Packed 1773 r1773Den 1536 768 404 881 25 r1773Part2 r1773Part3
private theorem r1773S0N2708 : Budget r1773Packed 1773 r1773Den 0 2708 1002 := @join r1773Packed 1773 r1773Den 0 1536 1172 96 906 r1773S0N1536 r1773S1536N1172
theorem r1773 : (∑ j : Row, |coeff 1773 j|) ≤ 8/10^11 :=
  close_row 1773 (p:=r1773Packed) (d:=r1773Den) (b:=1002) r1773Bits r1773Scale (by decide) r1773S0N2708
#print axioms r1773
end HopfSpec.MixedReport.FrozenRows.RowBatch
