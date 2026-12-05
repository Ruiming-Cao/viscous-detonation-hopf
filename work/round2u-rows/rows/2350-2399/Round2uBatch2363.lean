import Round2uBatch2363P0
import Round2uBatch2363P1
import Round2uBatch2363P2
import Round2uBatch2363P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2363S0N1536 : Budget r2363Packed 2363 r2363Den 0 1536 96 := @join r2363Packed 2363 r2363Den 0 768 768 48 48 r2363Part0 r2363Part1
private theorem r2363S1536N1172 : Budget r2363Packed 2363 r2363Den 1536 1172 325 := @join r2363Packed 2363 r2363Den 1536 768 404 48 277 r2363Part2 r2363Part3
private theorem r2363S0N2708 : Budget r2363Packed 2363 r2363Den 0 2708 421 := @join r2363Packed 2363 r2363Den 0 1536 1172 96 325 r2363S0N1536 r2363S1536N1172
theorem r2363 : (∑ j : Row, |coeff 2363 j|) ≤ 8/10^11 :=
  close_row 2363 (p:=r2363Packed) (d:=r2363Den) (b:=421) r2363Bits r2363Scale (by decide) r2363S0N2708
#print axioms r2363
end HopfSpec.MixedReport.FrozenRows.RowBatch
