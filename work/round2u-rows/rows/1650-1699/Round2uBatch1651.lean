import Round2uBatch1651P0
import Round2uBatch1651P1
import Round2uBatch1651P2
import Round2uBatch1651P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1651S0N1536 : Budget r1651Packed 1651 r1651Den 0 1536 96 := @join r1651Packed 1651 r1651Den 0 768 768 48 48 r1651Part0 r1651Part1
private theorem r1651S1536N1172 : Budget r1651Packed 1651 r1651Den 1536 1172 678 := @join r1651Packed 1651 r1651Den 1536 768 404 653 25 r1651Part2 r1651Part3
private theorem r1651S0N2708 : Budget r1651Packed 1651 r1651Den 0 2708 774 := @join r1651Packed 1651 r1651Den 0 1536 1172 96 678 r1651S0N1536 r1651S1536N1172
theorem r1651 : (∑ j : Row, |coeff 1651 j|) ≤ 8/10^11 :=
  close_row 1651 (p:=r1651Packed) (d:=r1651Den) (b:=774) r1651Bits r1651Scale (by decide) r1651S0N2708
#print axioms r1651
end HopfSpec.MixedReport.FrozenRows.RowBatch
