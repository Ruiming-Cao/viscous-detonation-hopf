import Round2uBatch0370P0
import Round2uBatch0370P1
import Round2uBatch0370P2
import Round2uBatch0370P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0370S0N1536 : Budget r0370Packed 370 r0370Den 0 1536 3713 := @join r0370Packed 370 r0370Den 0 768 768 1230 2483 r0370Part0 r0370Part1
private theorem r0370S1536N1172 : Budget r0370Packed 370 r0370Den 1536 1172 2350 := @join r0370Packed 370 r0370Den 1536 768 404 2324 26 r0370Part2 r0370Part3
private theorem r0370S0N2708 : Budget r0370Packed 370 r0370Den 0 2708 6063 := @join r0370Packed 370 r0370Den 0 1536 1172 3713 2350 r0370S0N1536 r0370S1536N1172
theorem r0370 : (∑ j : Row, |coeff 370 j|) ≤ 8/10^11 :=
  close_row 370 (p:=r0370Packed) (d:=r0370Den) (b:=6063) r0370Bits r0370Scale (by decide) r0370S0N2708
#print axioms r0370
end HopfSpec.MixedReport.FrozenRows.RowBatch
