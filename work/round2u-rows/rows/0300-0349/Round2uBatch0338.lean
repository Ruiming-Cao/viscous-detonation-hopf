import Round2uBatch0338P0
import Round2uBatch0338P1
import Round2uBatch0338P2
import Round2uBatch0338P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0338S0N1536 : Budget r0338Packed 338 r0338Den 0 1536 3652 := @join r0338Packed 338 r0338Den 0 768 768 1308 2344 r0338Part0 r0338Part1
private theorem r0338S1536N1172 : Budget r0338Packed 338 r0338Den 1536 1172 2377 := @join r0338Packed 338 r0338Den 1536 768 404 2352 25 r0338Part2 r0338Part3
private theorem r0338S0N2708 : Budget r0338Packed 338 r0338Den 0 2708 6029 := @join r0338Packed 338 r0338Den 0 1536 1172 3652 2377 r0338S0N1536 r0338S1536N1172
theorem r0338 : (∑ j : Row, |coeff 338 j|) ≤ 8/10^11 :=
  close_row 338 (p:=r0338Packed) (d:=r0338Den) (b:=6029) r0338Bits r0338Scale (by decide) r0338S0N2708
#print axioms r0338
end HopfSpec.MixedReport.FrozenRows.RowBatch
