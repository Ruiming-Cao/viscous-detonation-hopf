import Round2uBatch2676P0
import Round2uBatch2676P1
import Round2uBatch2676P2
import Round2uBatch2676P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2676S0N1536 : Budget r2676Packed 2676 r2676Den 0 1536 96 := @join r2676Packed 2676 r2676Den 0 768 768 48 48 r2676Part0 r2676Part1
private theorem r2676S1536N1172 : Budget r2676Packed 2676 r2676Den 1536 1172 347 := @join r2676Packed 2676 r2676Den 1536 768 404 48 299 r2676Part2 r2676Part3
private theorem r2676S0N2708 : Budget r2676Packed 2676 r2676Den 0 2708 443 := @join r2676Packed 2676 r2676Den 0 1536 1172 96 347 r2676S0N1536 r2676S1536N1172
theorem r2676 : (∑ j : Row, |coeff 2676 j|) ≤ 8/10^11 :=
  close_row 2676 (p:=r2676Packed) (d:=r2676Den) (b:=443) r2676Bits r2676Scale (by decide) r2676S0N2708
#print axioms r2676
end HopfSpec.MixedReport.FrozenRows.RowBatch
