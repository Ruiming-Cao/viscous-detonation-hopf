import Round2uBatch0671P0
import Round2uBatch0671P1
import Round2uBatch0671P2
import Round2uBatch0671P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0671S0N1536 : Budget r0671Packed 671 r0671Den 0 1536 959 := @join r0671Packed 671 r0671Den 0 768 768 176 783 r0671Part0 r0671Part1
private theorem r0671S1536N1172 : Budget r0671Packed 671 r0671Den 1536 1172 768 := @join r0671Packed 671 r0671Den 1536 768 404 743 25 r0671Part2 r0671Part3
private theorem r0671S0N2708 : Budget r0671Packed 671 r0671Den 0 2708 1727 := @join r0671Packed 671 r0671Den 0 1536 1172 959 768 r0671S0N1536 r0671S1536N1172
theorem r0671 : (∑ j : Row, |coeff 671 j|) ≤ 8/10^11 :=
  close_row 671 (p:=r0671Packed) (d:=r0671Den) (b:=1727) r0671Bits r0671Scale (by decide) r0671S0N2708
#print axioms r0671
end HopfSpec.MixedReport.FrozenRows.RowBatch
