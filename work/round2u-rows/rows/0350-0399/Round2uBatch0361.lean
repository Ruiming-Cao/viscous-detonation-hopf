import Round2uBatch0361P0
import Round2uBatch0361P1
import Round2uBatch0361P2
import Round2uBatch0361P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0361S0N1536 : Budget r0361Packed 361 r0361Den 0 1536 2036 := @join r0361Packed 361 r0361Den 0 768 768 711 1325 r0361Part0 r0361Part1
private theorem r0361S1536N1172 : Budget r0361Packed 361 r0361Den 1536 1172 1396 := @join r0361Packed 361 r0361Den 1536 768 404 1371 25 r0361Part2 r0361Part3
private theorem r0361S0N2708 : Budget r0361Packed 361 r0361Den 0 2708 3432 := @join r0361Packed 361 r0361Den 0 1536 1172 2036 1396 r0361S0N1536 r0361S1536N1172
theorem r0361 : (∑ j : Row, |coeff 361 j|) ≤ 8/10^11 :=
  close_row 361 (p:=r0361Packed) (d:=r0361Den) (b:=3432) r0361Bits r0361Scale (by decide) r0361S0N2708
#print axioms r0361
end HopfSpec.MixedReport.FrozenRows.RowBatch
