import Round2uBatch0757P0
import Round2uBatch0757P1
import Round2uBatch0757P2
import Round2uBatch0757P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0757S0N1536 : Budget r0757Packed 757 r0757Den 0 1536 1458 := @join r0757Packed 757 r0757Den 0 768 768 80 1378 r0757Part0 r0757Part1
private theorem r0757S1536N1172 : Budget r0757Packed 757 r0757Den 1536 1172 1404 := @join r0757Packed 757 r0757Den 1536 768 404 1379 25 r0757Part2 r0757Part3
private theorem r0757S0N2708 : Budget r0757Packed 757 r0757Den 0 2708 2862 := @join r0757Packed 757 r0757Den 0 1536 1172 1458 1404 r0757S0N1536 r0757S1536N1172
theorem r0757 : (∑ j : Row, |coeff 757 j|) ≤ 8/10^11 :=
  close_row 757 (p:=r0757Packed) (d:=r0757Den) (b:=2862) r0757Bits r0757Scale (by decide) r0757S0N2708
#print axioms r0757
end HopfSpec.MixedReport.FrozenRows.RowBatch
