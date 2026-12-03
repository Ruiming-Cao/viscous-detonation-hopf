import Round2uBatch0175P0
import Round2uBatch0175P1
import Round2uBatch0175P2
import Round2uBatch0175P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0175S0N1536 : Budget r0175Packed 175 r0175Den 0 1536 1335 := @join r0175Packed 175 r0175Den 0 768 768 614 721 r0175Part0 r0175Part1
private theorem r0175S1536N1172 : Budget r0175Packed 175 r0175Den 1536 1172 774 := @join r0175Packed 175 r0175Den 1536 768 404 749 25 r0175Part2 r0175Part3
private theorem r0175S0N2708 : Budget r0175Packed 175 r0175Den 0 2708 2109 := @join r0175Packed 175 r0175Den 0 1536 1172 1335 774 r0175S0N1536 r0175S1536N1172
theorem r0175 : (∑ j : Row, |coeff 175 j|) ≤ 8/10^11 :=
  close_row 175 (p:=r0175Packed) (d:=r0175Den) (b:=2109) r0175Bits r0175Scale (by decide) r0175S0N2708
#print axioms r0175
end HopfSpec.MixedReport.FrozenRows.RowBatch
