import Round2uBatch0441P0
import Round2uBatch0441P1
import Round2uBatch0441P2
import Round2uBatch0441P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0441S0N1536 : Budget r0441Packed 441 r0441Den 0 1536 1966 := @join r0441Packed 441 r0441Den 0 768 768 595 1371 r0441Part0 r0441Part1
private theorem r0441S1536N1172 : Budget r0441Packed 441 r0441Den 1536 1172 1320 := @join r0441Packed 441 r0441Den 1536 768 404 1295 25 r0441Part2 r0441Part3
private theorem r0441S0N2708 : Budget r0441Packed 441 r0441Den 0 2708 3286 := @join r0441Packed 441 r0441Den 0 1536 1172 1966 1320 r0441S0N1536 r0441S1536N1172
theorem r0441 : (∑ j : Row, |coeff 441 j|) ≤ 8/10^11 :=
  close_row 441 (p:=r0441Packed) (d:=r0441Den) (b:=3286) r0441Bits r0441Scale (by decide) r0441S0N2708
#print axioms r0441
end HopfSpec.MixedReport.FrozenRows.RowBatch
