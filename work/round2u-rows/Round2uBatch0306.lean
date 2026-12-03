import Round2uBatch0306P0
import Round2uBatch0306P1
import Round2uBatch0306P2
import Round2uBatch0306P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0306S0N1536 : Budget r0306Packed 306 r0306Den 0 1536 3533 := @join r0306Packed 306 r0306Den 0 768 768 1405 2128 r0306Part0 r0306Part1
private theorem r0306S1536N1172 : Budget r0306Packed 306 r0306Den 1536 1172 2378 := @join r0306Packed 306 r0306Den 1536 768 404 2353 25 r0306Part2 r0306Part3
private theorem r0306S0N2708 : Budget r0306Packed 306 r0306Den 0 2708 5911 := @join r0306Packed 306 r0306Den 0 1536 1172 3533 2378 r0306S0N1536 r0306S1536N1172
theorem r0306 : (∑ j : Row, |coeff 306 j|) ≤ 8/10^11 :=
  close_row 306 (p:=r0306Packed) (d:=r0306Den) (b:=5911) r0306Bits r0306Scale (by decide) r0306S0N2708
#print axioms r0306
end HopfSpec.MixedReport.FrozenRows.RowBatch
