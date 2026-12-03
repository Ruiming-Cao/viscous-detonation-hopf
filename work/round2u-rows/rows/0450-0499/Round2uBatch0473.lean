import Round2uBatch0473P0
import Round2uBatch0473P1
import Round2uBatch0473P2
import Round2uBatch0473P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0473S0N1536 : Budget r0473Packed 473 r0473Den 0 1536 1920 := @join r0473Packed 473 r0473Den 0 768 768 544 1376 r0473Part0 r0473Part1
private theorem r0473S1536N1172 : Budget r0473Packed 473 r0473Den 1536 1172 1333 := @join r0473Packed 473 r0473Den 1536 768 404 1308 25 r0473Part2 r0473Part3
private theorem r0473S0N2708 : Budget r0473Packed 473 r0473Den 0 2708 3253 := @join r0473Packed 473 r0473Den 0 1536 1172 1920 1333 r0473S0N1536 r0473S1536N1172
theorem r0473 : (∑ j : Row, |coeff 473 j|) ≤ 8/10^11 :=
  close_row 473 (p:=r0473Packed) (d:=r0473Den) (b:=3253) r0473Bits r0473Scale (by decide) r0473S0N2708
#print axioms r0473
end HopfSpec.MixedReport.FrozenRows.RowBatch
