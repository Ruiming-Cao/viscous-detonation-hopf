import Round2uBatch2474P0
import Round2uBatch2474P1
import Round2uBatch2474P2
import Round2uBatch2474P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2474S0N1536 : Budget r2474Packed 2474 r2474Den 0 1536 96 := @join r2474Packed 2474 r2474Den 0 768 768 48 48 r2474Part0 r2474Part1
private theorem r2474S1536N1172 : Budget r2474Packed 2474 r2474Den 1536 1172 6231 := @join r2474Packed 2474 r2474Den 1536 768 404 48 6183 r2474Part2 r2474Part3
private theorem r2474S0N2708 : Budget r2474Packed 2474 r2474Den 0 2708 6327 := @join r2474Packed 2474 r2474Den 0 1536 1172 96 6231 r2474S0N1536 r2474S1536N1172
theorem r2474 : (∑ j : Row, |coeff 2474 j|) ≤ 8/10^11 :=
  close_row 2474 (p:=r2474Packed) (d:=r2474Den) (b:=6327) r2474Bits r2474Scale (by decide) r2474S0N2708
#print axioms r2474
end HopfSpec.MixedReport.FrozenRows.RowBatch
