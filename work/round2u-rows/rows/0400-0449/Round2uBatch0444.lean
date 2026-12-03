import Round2uBatch0444P0
import Round2uBatch0444P1
import Round2uBatch0444P2
import Round2uBatch0444P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0444S0N1536 : Budget r0444Packed 444 r0444Den 0 1536 817 := @join r0444Packed 444 r0444Den 0 768 768 267 550 r0444Part0 r0444Part1
private theorem r0444S1536N1172 : Budget r0444Packed 444 r0444Den 1536 1172 579 := @join r0444Packed 444 r0444Den 1536 768 404 554 25 r0444Part2 r0444Part3
private theorem r0444S0N2708 : Budget r0444Packed 444 r0444Den 0 2708 1396 := @join r0444Packed 444 r0444Den 0 1536 1172 817 579 r0444S0N1536 r0444S1536N1172
theorem r0444 : (∑ j : Row, |coeff 444 j|) ≤ 8/10^11 :=
  close_row 444 (p:=r0444Packed) (d:=r0444Den) (b:=1396) r0444Bits r0444Scale (by decide) r0444S0N2708
#print axioms r0444
end HopfSpec.MixedReport.FrozenRows.RowBatch
