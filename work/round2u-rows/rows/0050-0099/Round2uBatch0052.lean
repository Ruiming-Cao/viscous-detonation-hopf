import Round2uBatch0052P0
import Round2uBatch0052P1
import Round2uBatch0052P2
import Round2uBatch0052P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0052S0N1536 : Budget r0052Packed 52 r0052Den 0 1536 1085 := @join r0052Packed 52 r0052Den 0 768 768 512 573 r0052Part0 r0052Part1
private theorem r0052S1536N1172 : Budget r0052Packed 52 r0052Den 1536 1172 587 := @join r0052Packed 52 r0052Den 1536 768 404 562 25 r0052Part2 r0052Part3
private theorem r0052S0N2708 : Budget r0052Packed 52 r0052Den 0 2708 1672 := @join r0052Packed 52 r0052Den 0 1536 1172 1085 587 r0052S0N1536 r0052S1536N1172
theorem r0052 : (∑ j : Row, |coeff 52 j|) ≤ 8/10^11 :=
  close_row 52 (p:=r0052Packed) (d:=r0052Den) (b:=1672) r0052Bits r0052Scale (by decide) r0052S0N2708
#print axioms r0052
end HopfSpec.MixedReport.FrozenRows.RowBatch
