import Round2uBatch0790P0
import Round2uBatch0790P1
import Round2uBatch0790P2
import Round2uBatch0790P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0790S0N1536 : Budget r0790Packed 790 r0790Den 0 1536 2153 := @join r0790Packed 790 r0790Den 0 768 768 50 2103 r0790Part0 r0790Part1
private theorem r0790S1536N1172 : Budget r0790Packed 790 r0790Den 1536 1172 2297 := @join r0790Packed 790 r0790Den 1536 768 404 2272 25 r0790Part2 r0790Part3
private theorem r0790S0N2708 : Budget r0790Packed 790 r0790Den 0 2708 4450 := @join r0790Packed 790 r0790Den 0 1536 1172 2153 2297 r0790S0N1536 r0790S1536N1172
theorem r0790 : (∑ j : Row, |coeff 790 j|) ≤ 8/10^11 :=
  close_row 790 (p:=r0790Packed) (d:=r0790Den) (b:=4450) r0790Bits r0790Scale (by decide) r0790S0N2708
#print axioms r0790
end HopfSpec.MixedReport.FrozenRows.RowBatch
