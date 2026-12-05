import Round2uBatch0861P0
import Round2uBatch0861P1
import Round2uBatch0861P2
import Round2uBatch0861P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0861S0N1536 : Budget r0861Packed 861 r0861Den 0 1536 1319 := @join r0861Packed 861 r0861Den 0 768 768 48 1271 r0861Part0 r0861Part1
private theorem r0861S1536N1172 : Budget r0861Packed 861 r0861Den 1536 1172 1420 := @join r0861Packed 861 r0861Den 1536 768 404 1395 25 r0861Part2 r0861Part3
private theorem r0861S0N2708 : Budget r0861Packed 861 r0861Den 0 2708 2739 := @join r0861Packed 861 r0861Den 0 1536 1172 1319 1420 r0861S0N1536 r0861S1536N1172
theorem r0861 : (∑ j : Row, |coeff 861 j|) ≤ 8/10^11 :=
  close_row 861 (p:=r0861Packed) (d:=r0861Den) (b:=2739) r0861Bits r0861Scale (by decide) r0861S0N2708
#print axioms r0861
end HopfSpec.MixedReport.FrozenRows.RowBatch
