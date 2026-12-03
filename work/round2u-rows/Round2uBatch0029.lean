import Round2uBatch0029P0
import Round2uBatch0029P1
import Round2uBatch0029P2
import Round2uBatch0029P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0029S0N1536 : Budget r0029Packed 29 r0029Den 0 1536 2445 := @join r0029Packed 29 r0029Den 0 768 768 1196 1249 r0029Part0 r0029Part1
private theorem r0029S1536N1172 : Budget r0029Packed 29 r0029Den 1536 1172 1302 := @join r0029Packed 29 r0029Den 1536 768 404 1277 25 r0029Part2 r0029Part3
private theorem r0029S0N2708 : Budget r0029Packed 29 r0029Den 0 2708 3747 := @join r0029Packed 29 r0029Den 0 1536 1172 2445 1302 r0029S0N1536 r0029S1536N1172
theorem r0029 : (∑ j : Row, |coeff 29 j|) ≤ 8/10^11 :=
  close_row 29 (p:=r0029Packed) (d:=r0029Den) (b:=3747) r0029Bits r0029Scale (by decide) r0029S0N2708
#print axioms r0029
end HopfSpec.MixedReport.FrozenRows.RowBatch
