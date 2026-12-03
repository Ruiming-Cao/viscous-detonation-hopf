import Round2uBatch0676P0
import Round2uBatch0676P1
import Round2uBatch0676P2
import Round2uBatch0676P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0676S0N1536 : Budget r0676Packed 676 r0676Den 0 1536 698 := @join r0676Packed 676 r0676Den 0 768 768 109 589 r0676Part0 r0676Part1
private theorem r0676S1536N1172 : Budget r0676Packed 676 r0676Den 1536 1172 666 := @join r0676Packed 676 r0676Den 1536 768 404 641 25 r0676Part2 r0676Part3
private theorem r0676S0N2708 : Budget r0676Packed 676 r0676Den 0 2708 1364 := @join r0676Packed 676 r0676Den 0 1536 1172 698 666 r0676S0N1536 r0676S1536N1172
theorem r0676 : (∑ j : Row, |coeff 676 j|) ≤ 8/10^11 :=
  close_row 676 (p:=r0676Packed) (d:=r0676Den) (b:=1364) r0676Bits r0676Scale (by decide) r0676S0N2708
#print axioms r0676
end HopfSpec.MixedReport.FrozenRows.RowBatch
