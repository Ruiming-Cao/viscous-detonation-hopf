import Round2uBatch0223P0
import Round2uBatch0223P1
import Round2uBatch0223P2
import Round2uBatch0223P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0223S0N1536 : Budget r0223Packed 223 r0223Den 0 1536 1294 := @join r0223Packed 223 r0223Den 0 768 768 585 709 r0223Part0 r0223Part1
private theorem r0223S1536N1172 : Budget r0223Packed 223 r0223Den 1536 1172 808 := @join r0223Packed 223 r0223Den 1536 768 404 783 25 r0223Part2 r0223Part3
private theorem r0223S0N2708 : Budget r0223Packed 223 r0223Den 0 2708 2102 := @join r0223Packed 223 r0223Den 0 1536 1172 1294 808 r0223S0N1536 r0223S1536N1172
theorem r0223 : (∑ j : Row, |coeff 223 j|) ≤ 8/10^11 :=
  close_row 223 (p:=r0223Packed) (d:=r0223Den) (b:=2102) r0223Bits r0223Scale (by decide) r0223S0N2708
#print axioms r0223
end HopfSpec.MixedReport.FrozenRows.RowBatch
