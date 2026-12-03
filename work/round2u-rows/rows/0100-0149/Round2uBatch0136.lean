import Round2uBatch0136P0
import Round2uBatch0136P1
import Round2uBatch0136P2
import Round2uBatch0136P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0136S0N1536 : Budget r0136Packed 136 r0136Den 0 1536 1062 := @join r0136Packed 136 r0136Den 0 768 768 458 604 r0136Part0 r0136Part1
private theorem r0136S1536N1172 : Budget r0136Packed 136 r0136Den 1536 1172 565 := @join r0136Packed 136 r0136Den 1536 768 404 540 25 r0136Part2 r0136Part3
private theorem r0136S0N2708 : Budget r0136Packed 136 r0136Den 0 2708 1627 := @join r0136Packed 136 r0136Den 0 1536 1172 1062 565 r0136S0N1536 r0136S1536N1172
theorem r0136 : (∑ j : Row, |coeff 136 j|) ≤ 8/10^11 :=
  close_row 136 (p:=r0136Packed) (d:=r0136Den) (b:=1627) r0136Bits r0136Scale (by decide) r0136S0N2708
#print axioms r0136
end HopfSpec.MixedReport.FrozenRows.RowBatch
