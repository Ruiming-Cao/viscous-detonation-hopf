import Round2uBatch0780P0
import Round2uBatch0780P1
import Round2uBatch0780P2
import Round2uBatch0780P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0780S0N1536 : Budget r0780Packed 780 r0780Den 0 1536 637 := @join r0780Packed 780 r0780Den 0 768 768 48 589 r0780Part0 r0780Part1
private theorem r0780S1536N1172 : Budget r0780Packed 780 r0780Den 1536 1172 625 := @join r0780Packed 780 r0780Den 1536 768 404 600 25 r0780Part2 r0780Part3
private theorem r0780S0N2708 : Budget r0780Packed 780 r0780Den 0 2708 1262 := @join r0780Packed 780 r0780Den 0 1536 1172 637 625 r0780S0N1536 r0780S1536N1172
theorem r0780 : (∑ j : Row, |coeff 780 j|) ≤ 8/10^11 :=
  close_row 780 (p:=r0780Packed) (d:=r0780Den) (b:=1262) r0780Bits r0780Scale (by decide) r0780S0N2708
#print axioms r0780
end HopfSpec.MixedReport.FrozenRows.RowBatch
