import Round2uBatch0292P0
import Round2uBatch0292P1
import Round2uBatch0292P2
import Round2uBatch0292P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0292S0N1536 : Budget r0292Packed 292 r0292Den 0 1536 913 := @join r0292Packed 292 r0292Den 0 768 768 364 549 r0292Part0 r0292Part1
private theorem r0292S1536N1172 : Budget r0292Packed 292 r0292Den 1536 1172 580 := @join r0292Packed 292 r0292Den 1536 768 404 555 25 r0292Part2 r0292Part3
private theorem r0292S0N2708 : Budget r0292Packed 292 r0292Den 0 2708 1493 := @join r0292Packed 292 r0292Den 0 1536 1172 913 580 r0292S0N1536 r0292S1536N1172
theorem r0292 : (∑ j : Row, |coeff 292 j|) ≤ 8/10^11 :=
  close_row 292 (p:=r0292Packed) (d:=r0292Den) (b:=1493) r0292Bits r0292Scale (by decide) r0292S0N2708
#print axioms r0292
end HopfSpec.MixedReport.FrozenRows.RowBatch
