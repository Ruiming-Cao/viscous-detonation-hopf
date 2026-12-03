import Round2uBatch0279P0
import Round2uBatch0279P1
import Round2uBatch0279P2
import Round2uBatch0279P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0279S0N1536 : Budget r0279Packed 279 r0279Den 0 1536 1287 := @join r0279Packed 279 r0279Den 0 768 768 529 758 r0279Part0 r0279Part1
private theorem r0279S1536N1172 : Budget r0279Packed 279 r0279Den 1536 1172 777 := @join r0279Packed 279 r0279Den 1536 768 404 752 25 r0279Part2 r0279Part3
private theorem r0279S0N2708 : Budget r0279Packed 279 r0279Den 0 2708 2064 := @join r0279Packed 279 r0279Den 0 1536 1172 1287 777 r0279S0N1536 r0279S1536N1172
theorem r0279 : (∑ j : Row, |coeff 279 j|) ≤ 8/10^11 :=
  close_row 279 (p:=r0279Packed) (d:=r0279Den) (b:=2064) r0279Bits r0279Scale (by decide) r0279S0N2708
#print axioms r0279
end HopfSpec.MixedReport.FrozenRows.RowBatch
