import Round2uBatch0545P0
import Round2uBatch0545P1
import Round2uBatch0545P2
import Round2uBatch0545P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0545S0N1536 : Budget r0545Packed 545 r0545Den 0 1536 1812 := @join r0545Packed 545 r0545Den 0 768 768 431 1381 r0545Part0 r0545Part1
private theorem r0545S1536N1172 : Budget r0545Packed 545 r0545Den 1536 1172 1470 := @join r0545Packed 545 r0545Den 1536 768 404 1445 25 r0545Part2 r0545Part3
private theorem r0545S0N2708 : Budget r0545Packed 545 r0545Den 0 2708 3282 := @join r0545Packed 545 r0545Den 0 1536 1172 1812 1470 r0545S0N1536 r0545S1536N1172
theorem r0545 : (∑ j : Row, |coeff 545 j|) ≤ 8/10^11 :=
  close_row 545 (p:=r0545Packed) (d:=r0545Den) (b:=3282) r0545Bits r0545Scale (by decide) r0545S0N2708
#print axioms r0545
end HopfSpec.MixedReport.FrozenRows.RowBatch
