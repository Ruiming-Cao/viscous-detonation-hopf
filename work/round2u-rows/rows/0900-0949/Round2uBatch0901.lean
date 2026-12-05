import Round2uBatch0901P0
import Round2uBatch0901P1
import Round2uBatch0901P2
import Round2uBatch0901P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0901S0N1536 : Budget r0901Packed 901 r0901Den 0 1536 1224 := @join r0901Packed 901 r0901Den 0 768 768 48 1176 r0901Part0 r0901Part1
private theorem r0901S1536N1172 : Budget r0901Packed 901 r0901Den 1536 1172 1402 := @join r0901Packed 901 r0901Den 1536 768 404 1376 26 r0901Part2 r0901Part3
private theorem r0901S0N2708 : Budget r0901Packed 901 r0901Den 0 2708 2626 := @join r0901Packed 901 r0901Den 0 1536 1172 1224 1402 r0901S0N1536 r0901S1536N1172
theorem r0901 : (∑ j : Row, |coeff 901 j|) ≤ 8/10^11 :=
  close_row 901 (p:=r0901Packed) (d:=r0901Den) (b:=2626) r0901Bits r0901Scale (by decide) r0901S0N2708
#print axioms r0901
end HopfSpec.MixedReport.FrozenRows.RowBatch
