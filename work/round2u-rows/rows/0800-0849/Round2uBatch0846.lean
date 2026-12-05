import Round2uBatch0846P0
import Round2uBatch0846P1
import Round2uBatch0846P2
import Round2uBatch0846P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0846S0N1536 : Budget r0846Packed 846 r0846Den 0 1536 2127 := @join r0846Packed 846 r0846Den 0 768 768 48 2079 r0846Part0 r0846Part1
private theorem r0846S1536N1172 : Budget r0846Packed 846 r0846Den 1536 1172 2394 := @join r0846Packed 846 r0846Den 1536 768 404 2369 25 r0846Part2 r0846Part3
private theorem r0846S0N2708 : Budget r0846Packed 846 r0846Den 0 2708 4521 := @join r0846Packed 846 r0846Den 0 1536 1172 2127 2394 r0846S0N1536 r0846S1536N1172
theorem r0846 : (∑ j : Row, |coeff 846 j|) ≤ 8/10^11 :=
  close_row 846 (p:=r0846Packed) (d:=r0846Den) (b:=4521) r0846Bits r0846Scale (by decide) r0846S0N2708
#print axioms r0846
end HopfSpec.MixedReport.FrozenRows.RowBatch
