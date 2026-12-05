import Round2uBatch1754P0
import Round2uBatch1754P1
import Round2uBatch1754P2
import Round2uBatch1754P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1754S0N1536 : Budget r1754Packed 1754 r1754Den 0 1536 96 := @join r1754Packed 1754 r1754Den 0 768 768 48 48 r1754Part0 r1754Part1
private theorem r1754S1536N1172 : Budget r1754Packed 1754 r1754Den 1536 1172 1595 := @join r1754Packed 1754 r1754Den 1536 768 404 1569 26 r1754Part2 r1754Part3
private theorem r1754S0N2708 : Budget r1754Packed 1754 r1754Den 0 2708 1691 := @join r1754Packed 1754 r1754Den 0 1536 1172 96 1595 r1754S0N1536 r1754S1536N1172
theorem r1754 : (∑ j : Row, |coeff 1754 j|) ≤ 8/10^11 :=
  close_row 1754 (p:=r1754Packed) (d:=r1754Den) (b:=1691) r1754Bits r1754Scale (by decide) r1754S0N2708
#print axioms r1754
end HopfSpec.MixedReport.FrozenRows.RowBatch
