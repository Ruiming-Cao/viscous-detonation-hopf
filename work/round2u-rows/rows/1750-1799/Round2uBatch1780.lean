import Round2uBatch1780P0
import Round2uBatch1780P1
import Round2uBatch1780P2
import Round2uBatch1780P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1780S0N1536 : Budget r1780Packed 1780 r1780Den 0 1536 96 := @join r1780Packed 1780 r1780Den 0 768 768 48 48 r1780Part0 r1780Part1
private theorem r1780S1536N1172 : Budget r1780Packed 1780 r1780Den 1536 1172 404 := @join r1780Packed 1780 r1780Den 1536 768 404 379 25 r1780Part2 r1780Part3
private theorem r1780S0N2708 : Budget r1780Packed 1780 r1780Den 0 2708 500 := @join r1780Packed 1780 r1780Den 0 1536 1172 96 404 r1780S0N1536 r1780S1536N1172
theorem r1780 : (∑ j : Row, |coeff 1780 j|) ≤ 8/10^11 :=
  close_row 1780 (p:=r1780Packed) (d:=r1780Den) (b:=500) r1780Bits r1780Scale (by decide) r1780S0N2708
#print axioms r1780
end HopfSpec.MixedReport.FrozenRows.RowBatch
