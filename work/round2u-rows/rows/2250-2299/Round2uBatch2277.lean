import Round2uBatch2277P0
import Round2uBatch2277P1
import Round2uBatch2277P2
import Round2uBatch2277P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2277S0N1536 : Budget r2277Packed 2277 r2277Den 0 1536 96 := @join r2277Packed 2277 r2277Den 0 768 768 48 48 r2277Part0 r2277Part1
private theorem r2277S1536N1172 : Budget r2277Packed 2277 r2277Den 1536 1172 193 := @join r2277Packed 2277 r2277Den 1536 768 404 104 89 r2277Part2 r2277Part3
private theorem r2277S0N2708 : Budget r2277Packed 2277 r2277Den 0 2708 289 := @join r2277Packed 2277 r2277Den 0 1536 1172 96 193 r2277S0N1536 r2277S1536N1172
theorem r2277 : (∑ j : Row, |coeff 2277 j|) ≤ 8/10^11 :=
  close_row 2277 (p:=r2277Packed) (d:=r2277Den) (b:=289) r2277Bits r2277Scale (by decide) r2277S0N2708
#print axioms r2277
end HopfSpec.MixedReport.FrozenRows.RowBatch
