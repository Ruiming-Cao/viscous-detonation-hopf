import Round2uBatch0572P0
import Round2uBatch0572P1
import Round2uBatch0572P2
import Round2uBatch0572P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0572S0N1536 : Budget r0572Packed 572 r0572Den 0 1536 743 := @join r0572Packed 572 r0572Den 0 768 768 178 565 r0572Part0 r0572Part1
private theorem r0572S1536N1172 : Budget r0572Packed 572 r0572Den 1536 1172 613 := @join r0572Packed 572 r0572Den 1536 768 404 588 25 r0572Part2 r0572Part3
private theorem r0572S0N2708 : Budget r0572Packed 572 r0572Den 0 2708 1356 := @join r0572Packed 572 r0572Den 0 1536 1172 743 613 r0572S0N1536 r0572S1536N1172
theorem r0572 : (∑ j : Row, |coeff 572 j|) ≤ 8/10^11 :=
  close_row 572 (p:=r0572Packed) (d:=r0572Den) (b:=1356) r0572Bits r0572Scale (by decide) r0572S0N2708
#print axioms r0572
end HopfSpec.MixedReport.FrozenRows.RowBatch
