import Round2uBatch0923P0
import Round2uBatch0923P1
import Round2uBatch0923P2
import Round2uBatch0923P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0923S0N1536 : Budget r0923Packed 923 r0923Den 0 1536 757 := @join r0923Packed 923 r0923Den 0 768 768 48 709 r0923Part0 r0923Part1
private theorem r0923S1536N1172 : Budget r0923Packed 923 r0923Den 1536 1172 803 := @join r0923Packed 923 r0923Den 1536 768 404 778 25 r0923Part2 r0923Part3
private theorem r0923S0N2708 : Budget r0923Packed 923 r0923Den 0 2708 1560 := @join r0923Packed 923 r0923Den 0 1536 1172 757 803 r0923S0N1536 r0923S1536N1172
theorem r0923 : (∑ j : Row, |coeff 923 j|) ≤ 8/10^11 :=
  close_row 923 (p:=r0923Packed) (d:=r0923Den) (b:=1560) r0923Bits r0923Scale (by decide) r0923S0N2708
#print axioms r0923
end HopfSpec.MixedReport.FrozenRows.RowBatch
