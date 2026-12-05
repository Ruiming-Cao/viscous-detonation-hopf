import Round2uBatch1790P0
import Round2uBatch1790P1
import Round2uBatch1790P2
import Round2uBatch1790P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1790S0N1536 : Budget r1790Packed 1790 r1790Den 0 1536 96 := @join r1790Packed 1790 r1790Den 0 768 768 48 48 r1790Part0 r1790Part1
private theorem r1790S1536N1172 : Budget r1790Packed 1790 r1790Den 1536 1172 1475 := @join r1790Packed 1790 r1790Den 1536 768 404 1449 26 r1790Part2 r1790Part3
private theorem r1790S0N2708 : Budget r1790Packed 1790 r1790Den 0 2708 1571 := @join r1790Packed 1790 r1790Den 0 1536 1172 96 1475 r1790S0N1536 r1790S1536N1172
theorem r1790 : (∑ j : Row, |coeff 1790 j|) ≤ 8/10^11 :=
  close_row 1790 (p:=r1790Packed) (d:=r1790Den) (b:=1571) r1790Bits r1790Scale (by decide) r1790S0N2708
#print axioms r1790
end HopfSpec.MixedReport.FrozenRows.RowBatch
