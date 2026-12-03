import Round2uBatch0194P0
import Round2uBatch0194P1
import Round2uBatch0194P2
import Round2uBatch0194P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0194S0N1536 : Budget r0194Packed 194 r0194Den 0 1536 4006 := @join r0194Packed 194 r0194Den 0 768 768 1793 2213 r0194Part0 r0194Part1
private theorem r0194S1536N1172 : Budget r0194Packed 194 r0194Den 1536 1172 2265 := @join r0194Packed 194 r0194Den 1536 768 404 2240 25 r0194Part2 r0194Part3
private theorem r0194S0N2708 : Budget r0194Packed 194 r0194Den 0 2708 6271 := @join r0194Packed 194 r0194Den 0 1536 1172 4006 2265 r0194S0N1536 r0194S1536N1172
theorem r0194 : (∑ j : Row, |coeff 194 j|) ≤ 8/10^11 :=
  close_row 194 (p:=r0194Packed) (d:=r0194Den) (b:=6271) r0194Bits r0194Scale (by decide) r0194S0N2708
#print axioms r0194
end HopfSpec.MixedReport.FrozenRows.RowBatch
