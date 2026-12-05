import Round2uBatch0769P0
import Round2uBatch0769P1
import Round2uBatch0769P2
import Round2uBatch0769P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0769S0N1536 : Budget r0769Packed 769 r0769Den 0 1536 1462 := @join r0769Packed 769 r0769Den 0 768 768 60 1402 r0769Part0 r0769Part1
private theorem r0769S1536N1172 : Budget r0769Packed 769 r0769Den 1536 1172 1352 := @join r0769Packed 769 r0769Den 1536 768 404 1327 25 r0769Part2 r0769Part3
private theorem r0769S0N2708 : Budget r0769Packed 769 r0769Den 0 2708 2814 := @join r0769Packed 769 r0769Den 0 1536 1172 1462 1352 r0769S0N1536 r0769S1536N1172
theorem r0769 : (∑ j : Row, |coeff 769 j|) ≤ 8/10^11 :=
  close_row 769 (p:=r0769Packed) (d:=r0769Den) (b:=2814) r0769Bits r0769Scale (by decide) r0769S0N2708
#print axioms r0769
end HopfSpec.MixedReport.FrozenRows.RowBatch
