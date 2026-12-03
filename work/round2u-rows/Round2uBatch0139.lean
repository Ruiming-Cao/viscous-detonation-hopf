import Round2uBatch0139P0
import Round2uBatch0139P1
import Round2uBatch0139P2
import Round2uBatch0139P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0139S0N1536 : Budget r0139Packed 139 r0139Den 0 1536 1414 := @join r0139Packed 139 r0139Den 0 768 768 645 769 r0139Part0 r0139Part1
private theorem r0139S1536N1172 : Budget r0139Packed 139 r0139Den 1536 1172 795 := @join r0139Packed 139 r0139Den 1536 768 404 770 25 r0139Part2 r0139Part3
private theorem r0139S0N2708 : Budget r0139Packed 139 r0139Den 0 2708 2209 := @join r0139Packed 139 r0139Den 0 1536 1172 1414 795 r0139S0N1536 r0139S1536N1172
theorem r0139 : (∑ j : Row, |coeff 139 j|) ≤ 8/10^11 :=
  close_row 139 (p:=r0139Packed) (d:=r0139Den) (b:=2209) r0139Bits r0139Scale (by decide) r0139S0N2708
#print axioms r0139
end HopfSpec.MixedReport.FrozenRows.RowBatch
