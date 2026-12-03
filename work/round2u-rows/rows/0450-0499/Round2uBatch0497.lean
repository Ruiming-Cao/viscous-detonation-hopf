import Round2uBatch0497P0
import Round2uBatch0497P1
import Round2uBatch0497P2
import Round2uBatch0497P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0497S0N1536 : Budget r0497Packed 497 r0497Den 0 1536 1817 := @join r0497Packed 497 r0497Den 0 768 768 509 1308 r0497Part0 r0497Part1
private theorem r0497S1536N1172 : Budget r0497Packed 497 r0497Den 1536 1172 1348 := @join r0497Packed 497 r0497Den 1536 768 404 1323 25 r0497Part2 r0497Part3
private theorem r0497S0N2708 : Budget r0497Packed 497 r0497Den 0 2708 3165 := @join r0497Packed 497 r0497Den 0 1536 1172 1817 1348 r0497S0N1536 r0497S1536N1172
theorem r0497 : (∑ j : Row, |coeff 497 j|) ≤ 8/10^11 :=
  close_row 497 (p:=r0497Packed) (d:=r0497Den) (b:=3165) r0497Bits r0497Scale (by decide) r0497S0N2708
#print axioms r0497
end HopfSpec.MixedReport.FrozenRows.RowBatch
