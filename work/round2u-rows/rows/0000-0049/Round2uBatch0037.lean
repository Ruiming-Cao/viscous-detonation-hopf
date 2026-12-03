import Round2uBatch0037P0
import Round2uBatch0037P1
import Round2uBatch0037P2
import Round2uBatch0037P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0037S0N1536 : Budget r0037Packed 37 r0037Den 0 1536 2525 := @join r0037Packed 37 r0037Den 0 768 768 1206 1319 r0037Part0 r0037Part1
private theorem r0037S1536N1172 : Budget r0037Packed 37 r0037Den 1536 1172 1389 := @join r0037Packed 37 r0037Den 1536 768 404 1364 25 r0037Part2 r0037Part3
private theorem r0037S0N2708 : Budget r0037Packed 37 r0037Den 0 2708 3914 := @join r0037Packed 37 r0037Den 0 1536 1172 2525 1389 r0037S0N1536 r0037S1536N1172
theorem r0037 : (∑ j : Row, |coeff 37 j|) ≤ 8/10^11 :=
  close_row 37 (p:=r0037Packed) (d:=r0037Den) (b:=3914) r0037Bits r0037Scale (by decide) r0037S0N2708
#print axioms r0037
end HopfSpec.MixedReport.FrozenRows.RowBatch
