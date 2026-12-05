import Round2uBatch1647P0
import Round2uBatch1647P1
import Round2uBatch1647P2
import Round2uBatch1647P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1647S0N1536 : Budget r1647Packed 1647 r1647Den 0 1536 96 := @join r1647Packed 1647 r1647Den 0 768 768 48 48 r1647Part0 r1647Part1
private theorem r1647S1536N1172 : Budget r1647Packed 1647 r1647Den 1536 1172 708 := @join r1647Packed 1647 r1647Den 1536 768 404 683 25 r1647Part2 r1647Part3
private theorem r1647S0N2708 : Budget r1647Packed 1647 r1647Den 0 2708 804 := @join r1647Packed 1647 r1647Den 0 1536 1172 96 708 r1647S0N1536 r1647S1536N1172
theorem r1647 : (∑ j : Row, |coeff 1647 j|) ≤ 8/10^11 :=
  close_row 1647 (p:=r1647Packed) (d:=r1647Den) (b:=804) r1647Bits r1647Scale (by decide) r1647S0N2708
#print axioms r1647
end HopfSpec.MixedReport.FrozenRows.RowBatch
