import Round2uBatch0532P0
import Round2uBatch0532P1
import Round2uBatch0532P2
import Round2uBatch0532P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0532S0N1536 : Budget r0532Packed 532 r0532Den 0 1536 771 := @join r0532Packed 532 r0532Den 0 768 768 204 567 r0532Part0 r0532Part1
private theorem r0532S1536N1172 : Budget r0532Packed 532 r0532Den 1536 1172 621 := @join r0532Packed 532 r0532Den 1536 768 404 596 25 r0532Part2 r0532Part3
private theorem r0532S0N2708 : Budget r0532Packed 532 r0532Den 0 2708 1392 := @join r0532Packed 532 r0532Den 0 1536 1172 771 621 r0532S0N1536 r0532S1536N1172
theorem r0532 : (∑ j : Row, |coeff 532 j|) ≤ 8/10^11 :=
  close_row 532 (p:=r0532Packed) (d:=r0532Den) (b:=1392) r0532Bits r0532Scale (by decide) r0532S0N2708
#print axioms r0532
end HopfSpec.MixedReport.FrozenRows.RowBatch
