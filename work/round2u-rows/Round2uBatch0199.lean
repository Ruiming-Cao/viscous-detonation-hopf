import Round2uBatch0199P0
import Round2uBatch0199P1
import Round2uBatch0199P2
import Round2uBatch0199P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0199S0N1536 : Budget r0199Packed 199 r0199Den 0 1536 1333 := @join r0199Packed 199 r0199Den 0 768 768 600 733 r0199Part0 r0199Part1
private theorem r0199S1536N1172 : Budget r0199Packed 199 r0199Den 1536 1172 809 := @join r0199Packed 199 r0199Den 1536 768 404 784 25 r0199Part2 r0199Part3
private theorem r0199S0N2708 : Budget r0199Packed 199 r0199Den 0 2708 2142 := @join r0199Packed 199 r0199Den 0 1536 1172 1333 809 r0199S0N1536 r0199S1536N1172
theorem r0199 : (∑ j : Row, |coeff 199 j|) ≤ 8/10^11 :=
  close_row 199 (p:=r0199Packed) (d:=r0199Den) (b:=2142) r0199Bits r0199Scale (by decide) r0199S0N2708
#print axioms r0199
end HopfSpec.MixedReport.FrozenRows.RowBatch
