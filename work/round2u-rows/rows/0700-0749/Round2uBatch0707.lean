import Round2uBatch0707P0
import Round2uBatch0707P1
import Round2uBatch0707P2
import Round2uBatch0707P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0707S0N1536 : Budget r0707Packed 707 r0707Den 0 1536 889 := @join r0707Packed 707 r0707Den 0 768 768 150 739 r0707Part0 r0707Part1
private theorem r0707S1536N1172 : Budget r0707Packed 707 r0707Den 1536 1172 751 := @join r0707Packed 707 r0707Den 1536 768 404 726 25 r0707Part2 r0707Part3
private theorem r0707S0N2708 : Budget r0707Packed 707 r0707Den 0 2708 1640 := @join r0707Packed 707 r0707Den 0 1536 1172 889 751 r0707S0N1536 r0707S1536N1172
theorem r0707 : (∑ j : Row, |coeff 707 j|) ≤ 8/10^11 :=
  close_row 707 (p:=r0707Packed) (d:=r0707Den) (b:=1640) r0707Bits r0707Scale (by decide) r0707S0N2708
#print axioms r0707
end HopfSpec.MixedReport.FrozenRows.RowBatch
