import Round2uBatch0995P0
import Round2uBatch0995P1
import Round2uBatch0995P2
import Round2uBatch0995P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0995S0N1536 : Budget r0995Packed 995 r0995Den 0 1536 711 := @join r0995Packed 995 r0995Den 0 768 768 48 663 r0995Part0 r0995Part1
private theorem r0995S1536N1172 : Budget r0995Packed 995 r0995Den 1536 1172 810 := @join r0995Packed 995 r0995Den 1536 768 404 785 25 r0995Part2 r0995Part3
private theorem r0995S0N2708 : Budget r0995Packed 995 r0995Den 0 2708 1521 := @join r0995Packed 995 r0995Den 0 1536 1172 711 810 r0995S0N1536 r0995S1536N1172
theorem r0995 : (∑ j : Row, |coeff 995 j|) ≤ 8/10^11 :=
  close_row 995 (p:=r0995Packed) (d:=r0995Den) (b:=1521) r0995Bits r0995Scale (by decide) r0995S0N2708
#print axioms r0995
end HopfSpec.MixedReport.FrozenRows.RowBatch
