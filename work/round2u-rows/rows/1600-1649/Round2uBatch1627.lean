import Round2uBatch1627P0
import Round2uBatch1627P1
import Round2uBatch1627P2
import Round2uBatch1627P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1627S0N1536 : Budget r1627Packed 1627 r1627Den 0 1536 96 := @join r1627Packed 1627 r1627Den 0 768 768 48 48 r1627Part0 r1627Part1
private theorem r1627S1536N1172 : Budget r1627Packed 1627 r1627Den 1536 1172 691 := @join r1627Packed 1627 r1627Den 1536 768 404 666 25 r1627Part2 r1627Part3
private theorem r1627S0N2708 : Budget r1627Packed 1627 r1627Den 0 2708 787 := @join r1627Packed 1627 r1627Den 0 1536 1172 96 691 r1627S0N1536 r1627S1536N1172
theorem r1627 : (∑ j : Row, |coeff 1627 j|) ≤ 8/10^11 :=
  close_row 1627 (p:=r1627Packed) (d:=r1627Den) (b:=787) r1627Bits r1627Scale (by decide) r1627S0N2708
#print axioms r1627
end HopfSpec.MixedReport.FrozenRows.RowBatch
