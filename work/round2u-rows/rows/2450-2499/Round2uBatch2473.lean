import Round2uBatch2473P0
import Round2uBatch2473P1
import Round2uBatch2473P2
import Round2uBatch2473P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2473S0N1536 : Budget r2473Packed 2473 r2473Den 0 1536 96 := @join r2473Packed 2473 r2473Den 0 768 768 48 48 r2473Part0 r2473Part1
private theorem r2473S1536N1172 : Budget r2473Packed 2473 r2473Den 1536 1172 3202 := @join r2473Packed 2473 r2473Den 1536 768 404 48 3154 r2473Part2 r2473Part3
private theorem r2473S0N2708 : Budget r2473Packed 2473 r2473Den 0 2708 3298 := @join r2473Packed 2473 r2473Den 0 1536 1172 96 3202 r2473S0N1536 r2473S1536N1172
theorem r2473 : (∑ j : Row, |coeff 2473 j|) ≤ 8/10^11 :=
  close_row 2473 (p:=r2473Packed) (d:=r2473Den) (b:=3298) r2473Bits r2473Scale (by decide) r2473S0N2708
#print axioms r2473
end HopfSpec.MixedReport.FrozenRows.RowBatch
