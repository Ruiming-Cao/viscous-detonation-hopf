import Round2uBatch0626P0
import Round2uBatch0626P1
import Round2uBatch0626P2
import Round2uBatch0626P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0626S0N1536 : Budget r0626Packed 626 r0626Den 0 1536 2816 := @join r0626Packed 626 r0626Den 0 768 768 498 2318 r0626Part0 r0626Part1
private theorem r0626S1536N1172 : Budget r0626Packed 626 r0626Den 1536 1172 2468 := @join r0626Packed 626 r0626Den 1536 768 404 2443 25 r0626Part2 r0626Part3
private theorem r0626S0N2708 : Budget r0626Packed 626 r0626Den 0 2708 5284 := @join r0626Packed 626 r0626Den 0 1536 1172 2816 2468 r0626S0N1536 r0626S1536N1172
theorem r0626 : (∑ j : Row, |coeff 626 j|) ≤ 8/10^11 :=
  close_row 626 (p:=r0626Packed) (d:=r0626Den) (b:=5284) r0626Bits r0626Scale (by decide) r0626S0N2708
#print axioms r0626
end HopfSpec.MixedReport.FrozenRows.RowBatch
