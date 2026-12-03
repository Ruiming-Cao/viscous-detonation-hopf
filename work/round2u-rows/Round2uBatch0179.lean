import Round2uBatch0179P0
import Round2uBatch0179P1
import Round2uBatch0179P2
import Round2uBatch0179P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0179S0N1536 : Budget r0179Packed 179 r0179Den 0 1536 1375 := @join r0179Packed 179 r0179Den 0 768 768 616 759 r0179Part0 r0179Part1
private theorem r0179S1536N1172 : Budget r0179Packed 179 r0179Den 1536 1172 846 := @join r0179Packed 179 r0179Den 1536 768 404 821 25 r0179Part2 r0179Part3
private theorem r0179S0N2708 : Budget r0179Packed 179 r0179Den 0 2708 2221 := @join r0179Packed 179 r0179Den 0 1536 1172 1375 846 r0179S0N1536 r0179S1536N1172
theorem r0179 : (∑ j : Row, |coeff 179 j|) ≤ 8/10^11 :=
  close_row 179 (p:=r0179Packed) (d:=r0179Den) (b:=2221) r0179Bits r0179Scale (by decide) r0179S0N2708
#print axioms r0179
end HopfSpec.MixedReport.FrozenRows.RowBatch
