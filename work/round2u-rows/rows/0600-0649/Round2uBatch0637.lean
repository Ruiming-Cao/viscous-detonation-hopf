import Round2uBatch0637P0
import Round2uBatch0637P1
import Round2uBatch0637P2
import Round2uBatch0637P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0637S0N1536 : Budget r0637Packed 637 r0637Den 0 1536 1571 := @join r0637Packed 637 r0637Den 0 768 768 276 1295 r0637Part0 r0637Part1
private theorem r0637S1536N1172 : Budget r0637Packed 637 r0637Den 1536 1172 1385 := @join r0637Packed 637 r0637Den 1536 768 404 1360 25 r0637Part2 r0637Part3
private theorem r0637S0N2708 : Budget r0637Packed 637 r0637Den 0 2708 2956 := @join r0637Packed 637 r0637Den 0 1536 1172 1571 1385 r0637S0N1536 r0637S1536N1172
theorem r0637 : (∑ j : Row, |coeff 637 j|) ≤ 8/10^11 :=
  close_row 637 (p:=r0637Packed) (d:=r0637Den) (b:=2956) r0637Bits r0637Scale (by decide) r0637S0N2708
#print axioms r0637
end HopfSpec.MixedReport.FrozenRows.RowBatch
