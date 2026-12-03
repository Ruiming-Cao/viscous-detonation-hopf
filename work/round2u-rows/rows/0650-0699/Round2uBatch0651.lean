import Round2uBatch0651P0
import Round2uBatch0651P1
import Round2uBatch0651P2
import Round2uBatch0651P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0651S0N1536 : Budget r0651Packed 651 r0651Den 0 1536 958 := @join r0651Packed 651 r0651Den 0 768 768 192 766 r0651Part0 r0651Part1
private theorem r0651S1536N1172 : Budget r0651Packed 651 r0651Den 1536 1172 778 := @join r0651Packed 651 r0651Den 1536 768 404 753 25 r0651Part2 r0651Part3
private theorem r0651S0N2708 : Budget r0651Packed 651 r0651Den 0 2708 1736 := @join r0651Packed 651 r0651Den 0 1536 1172 958 778 r0651S0N1536 r0651S1536N1172
theorem r0651 : (∑ j : Row, |coeff 651 j|) ≤ 8/10^11 :=
  close_row 651 (p:=r0651Packed) (d:=r0651Den) (b:=1736) r0651Bits r0651Scale (by decide) r0651S0N2708
#print axioms r0651
end HopfSpec.MixedReport.FrozenRows.RowBatch
