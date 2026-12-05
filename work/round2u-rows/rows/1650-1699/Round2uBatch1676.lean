import Round2uBatch1676P0
import Round2uBatch1676P1
import Round2uBatch1676P2
import Round2uBatch1676P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1676S0N1536 : Budget r1676Packed 1676 r1676Den 0 1536 96 := @join r1676Packed 1676 r1676Den 0 768 768 48 48 r1676Part0 r1676Part1
private theorem r1676S1536N1172 : Budget r1676Packed 1676 r1676Den 1536 1172 520 := @join r1676Packed 1676 r1676Den 1536 768 404 495 25 r1676Part2 r1676Part3
private theorem r1676S0N2708 : Budget r1676Packed 1676 r1676Den 0 2708 616 := @join r1676Packed 1676 r1676Den 0 1536 1172 96 520 r1676S0N1536 r1676S1536N1172
theorem r1676 : (∑ j : Row, |coeff 1676 j|) ≤ 8/10^11 :=
  close_row 1676 (p:=r1676Packed) (d:=r1676Den) (b:=616) r1676Bits r1676Scale (by decide) r1676S0N2708
#print axioms r1676
end HopfSpec.MixedReport.FrozenRows.RowBatch
