import Round2uBatch0345P0
import Round2uBatch0345P1
import Round2uBatch0345P2
import Round2uBatch0345P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0345S0N1536 : Budget r0345Packed 345 r0345Den 0 1536 2101 := @join r0345Packed 345 r0345Den 0 768 768 736 1365 r0345Part0 r0345Part1
private theorem r0345S1536N1172 : Budget r0345Packed 345 r0345Den 1536 1172 1332 := @join r0345Packed 345 r0345Den 1536 768 404 1307 25 r0345Part2 r0345Part3
private theorem r0345S0N2708 : Budget r0345Packed 345 r0345Den 0 2708 3433 := @join r0345Packed 345 r0345Den 0 1536 1172 2101 1332 r0345S0N1536 r0345S1536N1172
theorem r0345 : (∑ j : Row, |coeff 345 j|) ≤ 8/10^11 :=
  close_row 345 (p:=r0345Packed) (d:=r0345Den) (b:=3433) r0345Bits r0345Scale (by decide) r0345S0N2708
#print axioms r0345
end HopfSpec.MixedReport.FrozenRows.RowBatch
