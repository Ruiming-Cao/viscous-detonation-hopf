import Round2uBatch1292P0
import Round2uBatch1292P1
import Round2uBatch1292P2
import Round2uBatch1292P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1292S0N1536 : Budget r1292Packed 1292 r1292Den 0 1536 286 := @join r1292Packed 1292 r1292Den 0 768 768 48 238 r1292Part0 r1292Part1
private theorem r1292S1536N1172 : Budget r1292Packed 1292 r1292Den 1536 1172 610 := @join r1292Packed 1292 r1292Den 1536 768 404 585 25 r1292Part2 r1292Part3
private theorem r1292S0N2708 : Budget r1292Packed 1292 r1292Den 0 2708 896 := @join r1292Packed 1292 r1292Den 0 1536 1172 286 610 r1292S0N1536 r1292S1536N1172
theorem r1292 : (∑ j : Row, |coeff 1292 j|) ≤ 8/10^11 :=
  close_row 1292 (p:=r1292Packed) (d:=r1292Den) (b:=896) r1292Bits r1292Scale (by decide) r1292S0N2708
#print axioms r1292
end HopfSpec.MixedReport.FrozenRows.RowBatch
