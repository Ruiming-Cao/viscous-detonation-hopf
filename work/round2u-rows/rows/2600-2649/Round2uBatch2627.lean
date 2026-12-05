import Round2uBatch2627P0
import Round2uBatch2627P1
import Round2uBatch2627P2
import Round2uBatch2627P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2627S0N1536 : Budget r2627Packed 2627 r2627Den 0 1536 96 := @join r2627Packed 2627 r2627Den 0 768 768 48 48 r2627Part0 r2627Part1
private theorem r2627S1536N1172 : Budget r2627Packed 2627 r2627Den 1536 1172 927 := @join r2627Packed 2627 r2627Den 1536 768 404 48 879 r2627Part2 r2627Part3
private theorem r2627S0N2708 : Budget r2627Packed 2627 r2627Den 0 2708 1023 := @join r2627Packed 2627 r2627Den 0 1536 1172 96 927 r2627S0N1536 r2627S1536N1172
theorem r2627 : (∑ j : Row, |coeff 2627 j|) ≤ 8/10^11 :=
  close_row 2627 (p:=r2627Packed) (d:=r2627Den) (b:=1023) r2627Bits r2627Scale (by decide) r2627S0N2708
#print axioms r2627
end HopfSpec.MixedReport.FrozenRows.RowBatch
