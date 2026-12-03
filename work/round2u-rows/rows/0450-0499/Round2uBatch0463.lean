import Round2uBatch0463P0
import Round2uBatch0463P1
import Round2uBatch0463P2
import Round2uBatch0463P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0463S0N1536 : Budget r0463Packed 463 r0463Den 0 1536 1164 := @join r0463Packed 463 r0463Den 0 768 768 377 787 r0463Part0 r0463Part1
private theorem r0463S1536N1172 : Budget r0463Packed 463 r0463Den 1536 1172 828 := @join r0463Packed 463 r0463Den 1536 768 404 803 25 r0463Part2 r0463Part3
private theorem r0463S0N2708 : Budget r0463Packed 463 r0463Den 0 2708 1992 := @join r0463Packed 463 r0463Den 0 1536 1172 1164 828 r0463S0N1536 r0463S1536N1172
theorem r0463 : (∑ j : Row, |coeff 463 j|) ≤ 8/10^11 :=
  close_row 463 (p:=r0463Packed) (d:=r0463Den) (b:=1992) r0463Bits r0463Scale (by decide) r0463S0N2708
#print axioms r0463
end HopfSpec.MixedReport.FrozenRows.RowBatch
