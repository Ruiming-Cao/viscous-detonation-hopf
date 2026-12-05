import Round2uBatch0879P0
import Round2uBatch0879P1
import Round2uBatch0879P2
import Round2uBatch0879P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0879S0N1536 : Budget r0879Packed 879 r0879Den 0 1536 761 := @join r0879Packed 879 r0879Den 0 768 768 48 713 r0879Part0 r0879Part1
private theorem r0879S1536N1172 : Budget r0879Packed 879 r0879Den 1536 1172 749 := @join r0879Packed 879 r0879Den 1536 768 404 724 25 r0879Part2 r0879Part3
private theorem r0879S0N2708 : Budget r0879Packed 879 r0879Den 0 2708 1510 := @join r0879Packed 879 r0879Den 0 1536 1172 761 749 r0879S0N1536 r0879S1536N1172
theorem r0879 : (∑ j : Row, |coeff 879 j|) ≤ 8/10^11 :=
  close_row 879 (p:=r0879Packed) (d:=r0879Den) (b:=1510) r0879Bits r0879Scale (by decide) r0879S0N2708
#print axioms r0879
end HopfSpec.MixedReport.FrozenRows.RowBatch
