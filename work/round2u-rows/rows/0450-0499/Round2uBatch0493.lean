import Round2uBatch0493P0
import Round2uBatch0493P1
import Round2uBatch0493P2
import Round2uBatch0493P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0493S0N1536 : Budget r0493Packed 493 r0493Den 0 1536 1827 := @join r0493Packed 493 r0493Den 0 768 768 513 1314 r0493Part0 r0493Part1
private theorem r0493S1536N1172 : Budget r0493Packed 493 r0493Den 1536 1172 1394 := @join r0493Packed 493 r0493Den 1536 768 404 1369 25 r0493Part2 r0493Part3
private theorem r0493S0N2708 : Budget r0493Packed 493 r0493Den 0 2708 3221 := @join r0493Packed 493 r0493Den 0 1536 1172 1827 1394 r0493S0N1536 r0493S1536N1172
theorem r0493 : (∑ j : Row, |coeff 493 j|) ≤ 8/10^11 :=
  close_row 493 (p:=r0493Packed) (d:=r0493Den) (b:=3221) r0493Bits r0493Scale (by decide) r0493S0N2708
#print axioms r0493
end HopfSpec.MixedReport.FrozenRows.RowBatch
