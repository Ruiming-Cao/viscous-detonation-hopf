import Round2uBatch1765P0
import Round2uBatch1765P1
import Round2uBatch1765P2
import Round2uBatch1765P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1765S0N1536 : Budget r1765Packed 1765 r1765Den 0 1536 96 := @join r1765Packed 1765 r1765Den 0 768 768 48 48 r1765Part0 r1765Part1
private theorem r1765S1536N1172 : Budget r1765Packed 1765 r1765Den 1536 1172 936 := @join r1765Packed 1765 r1765Den 1536 768 404 911 25 r1765Part2 r1765Part3
private theorem r1765S0N2708 : Budget r1765Packed 1765 r1765Den 0 2708 1032 := @join r1765Packed 1765 r1765Den 0 1536 1172 96 936 r1765S0N1536 r1765S1536N1172
theorem r1765 : (∑ j : Row, |coeff 1765 j|) ≤ 8/10^11 :=
  close_row 1765 (p:=r1765Packed) (d:=r1765Den) (b:=1032) r1765Bits r1765Scale (by decide) r1765S0N2708
#print axioms r1765
end HopfSpec.MixedReport.FrozenRows.RowBatch
