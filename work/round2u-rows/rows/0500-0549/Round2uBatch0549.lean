import Round2uBatch0549P0
import Round2uBatch0549P1
import Round2uBatch0549P2
import Round2uBatch0549P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0549S0N1536 : Budget r0549Packed 549 r0549Den 0 1536 1815 := @join r0549Packed 549 r0549Den 0 768 768 428 1387 r0549Part0 r0549Part1
private theorem r0549S1536N1172 : Budget r0549Packed 549 r0549Den 1536 1172 1416 := @join r0549Packed 549 r0549Den 1536 768 404 1391 25 r0549Part2 r0549Part3
private theorem r0549S0N2708 : Budget r0549Packed 549 r0549Den 0 2708 3231 := @join r0549Packed 549 r0549Den 0 1536 1172 1815 1416 r0549S0N1536 r0549S1536N1172
theorem r0549 : (∑ j : Row, |coeff 549 j|) ≤ 8/10^11 :=
  close_row 549 (p:=r0549Packed) (d:=r0549Den) (b:=3231) r0549Bits r0549Scale (by decide) r0549S0N2708
#print axioms r0549
end HopfSpec.MixedReport.FrozenRows.RowBatch
