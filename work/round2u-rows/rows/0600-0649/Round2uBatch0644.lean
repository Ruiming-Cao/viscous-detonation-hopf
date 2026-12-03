import Round2uBatch0644P0
import Round2uBatch0644P1
import Round2uBatch0644P2
import Round2uBatch0644P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0644S0N1536 : Budget r0644Packed 644 r0644Den 0 1536 725 := @join r0644Packed 644 r0644Den 0 768 768 131 594 r0644Part0 r0644Part1
private theorem r0644S1536N1172 : Budget r0644Packed 644 r0644Den 1536 1172 642 := @join r0644Packed 644 r0644Den 1536 768 404 617 25 r0644Part2 r0644Part3
private theorem r0644S0N2708 : Budget r0644Packed 644 r0644Den 0 2708 1367 := @join r0644Packed 644 r0644Den 0 1536 1172 725 642 r0644S0N1536 r0644S1536N1172
theorem r0644 : (∑ j : Row, |coeff 644 j|) ≤ 8/10^11 :=
  close_row 644 (p:=r0644Packed) (d:=r0644Den) (b:=1367) r0644Bits r0644Scale (by decide) r0644S0N2708
#print axioms r0644
end HopfSpec.MixedReport.FrozenRows.RowBatch
