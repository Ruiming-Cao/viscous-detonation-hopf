import Round2uBatch0476P0
import Round2uBatch0476P1
import Round2uBatch0476P2
import Round2uBatch0476P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0476S0N1536 : Budget r0476Packed 476 r0476Den 0 1536 820 := @join r0476Packed 476 r0476Den 0 768 768 243 577 r0476Part0 r0476Part1
private theorem r0476S1536N1172 : Budget r0476Packed 476 r0476Den 1536 1172 623 := @join r0476Packed 476 r0476Den 1536 768 404 598 25 r0476Part2 r0476Part3
private theorem r0476S0N2708 : Budget r0476Packed 476 r0476Den 0 2708 1443 := @join r0476Packed 476 r0476Den 0 1536 1172 820 623 r0476S0N1536 r0476S1536N1172
theorem r0476 : (∑ j : Row, |coeff 476 j|) ≤ 8/10^11 :=
  close_row 476 (p:=r0476Packed) (d:=r0476Den) (b:=1443) r0476Bits r0476Scale (by decide) r0476S0N2708
#print axioms r0476
end HopfSpec.MixedReport.FrozenRows.RowBatch
