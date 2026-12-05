import Round2uBatch2292P0
import Round2uBatch2292P1
import Round2uBatch2292P2
import Round2uBatch2292P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2292S0N1536 : Budget r2292Packed 2292 r2292Den 0 1536 96 := @join r2292Packed 2292 r2292Den 0 768 768 48 48 r2292Part0 r2292Part1
private theorem r2292S1536N1172 : Budget r2292Packed 2292 r2292Den 1536 1172 122 := @join r2292Packed 2292 r2292Den 1536 768 404 58 64 r2292Part2 r2292Part3
private theorem r2292S0N2708 : Budget r2292Packed 2292 r2292Den 0 2708 218 := @join r2292Packed 2292 r2292Den 0 1536 1172 96 122 r2292S0N1536 r2292S1536N1172
theorem r2292 : (∑ j : Row, |coeff 2292 j|) ≤ 8/10^11 :=
  close_row 2292 (p:=r2292Packed) (d:=r2292Den) (b:=218) r2292Bits r2292Scale (by decide) r2292S0N2708
#print axioms r2292
end HopfSpec.MixedReport.FrozenRows.RowBatch
