import Round2uBatch0739P0
import Round2uBatch0739P1
import Round2uBatch0739P2
import Round2uBatch0739P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0739S0N1536 : Budget r0739Packed 739 r0739Den 0 1536 888 := @join r0739Packed 739 r0739Den 0 768 768 114 774 r0739Part0 r0739Part1
private theorem r0739S1536N1172 : Budget r0739Packed 739 r0739Den 1536 1172 736 := @join r0739Packed 739 r0739Den 1536 768 404 711 25 r0739Part2 r0739Part3
private theorem r0739S0N2708 : Budget r0739Packed 739 r0739Den 0 2708 1624 := @join r0739Packed 739 r0739Den 0 1536 1172 888 736 r0739S0N1536 r0739S1536N1172
theorem r0739 : (∑ j : Row, |coeff 739 j|) ≤ 8/10^11 :=
  close_row 739 (p:=r0739Packed) (d:=r0739Den) (b:=1624) r0739Bits r0739Scale (by decide) r0739S0N2708
#print axioms r0739
end HopfSpec.MixedReport.FrozenRows.RowBatch
