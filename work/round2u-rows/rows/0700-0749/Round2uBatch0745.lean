import Round2uBatch0745P0
import Round2uBatch0745P1
import Round2uBatch0745P2
import Round2uBatch0745P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0745S0N1536 : Budget r0745Packed 745 r0745Den 0 1536 1423 := @join r0745Packed 745 r0745Den 0 768 768 103 1320 r0745Part0 r0745Part1
private theorem r0745S1536N1172 : Budget r0745Packed 745 r0745Den 1536 1172 1411 := @join r0745Packed 745 r0745Den 1536 768 404 1386 25 r0745Part2 r0745Part3
private theorem r0745S0N2708 : Budget r0745Packed 745 r0745Den 0 2708 2834 := @join r0745Packed 745 r0745Den 0 1536 1172 1423 1411 r0745S0N1536 r0745S1536N1172
theorem r0745 : (∑ j : Row, |coeff 745 j|) ≤ 8/10^11 :=
  close_row 745 (p:=r0745Packed) (d:=r0745Den) (b:=2834) r0745Bits r0745Scale (by decide) r0745S0N2708
#print axioms r0745
end HopfSpec.MixedReport.FrozenRows.RowBatch
