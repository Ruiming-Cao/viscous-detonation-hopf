import Round2uBatch0627P0
import Round2uBatch0627P1
import Round2uBatch0627P2
import Round2uBatch0627P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0627S0N1536 : Budget r0627Packed 627 r0627Den 0 1536 992 := @join r0627Packed 627 r0627Den 0 768 768 215 777 r0627Part0 r0627Part1
private theorem r0627S1536N1172 : Budget r0627Packed 627 r0627Den 1536 1172 793 := @join r0627Packed 627 r0627Den 1536 768 404 768 25 r0627Part2 r0627Part3
private theorem r0627S0N2708 : Budget r0627Packed 627 r0627Den 0 2708 1785 := @join r0627Packed 627 r0627Den 0 1536 1172 992 793 r0627S0N1536 r0627S1536N1172
theorem r0627 : (∑ j : Row, |coeff 627 j|) ≤ 8/10^11 :=
  close_row 627 (p:=r0627Packed) (d:=r0627Den) (b:=1785) r0627Bits r0627Scale (by decide) r0627S0N2708
#print axioms r0627
end HopfSpec.MixedReport.FrozenRows.RowBatch
