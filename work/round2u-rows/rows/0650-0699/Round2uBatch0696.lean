import Round2uBatch0696P0
import Round2uBatch0696P1
import Round2uBatch0696P2
import Round2uBatch0696P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0696S0N1536 : Budget r0696Packed 696 r0696Den 0 1536 657 := @join r0696Packed 696 r0696Den 0 768 768 99 558 r0696Part0 r0696Part1
private theorem r0696S1536N1172 : Budget r0696Packed 696 r0696Den 1536 1172 612 := @join r0696Packed 696 r0696Den 1536 768 404 587 25 r0696Part2 r0696Part3
private theorem r0696S0N2708 : Budget r0696Packed 696 r0696Den 0 2708 1269 := @join r0696Packed 696 r0696Den 0 1536 1172 657 612 r0696S0N1536 r0696S1536N1172
theorem r0696 : (∑ j : Row, |coeff 696 j|) ≤ 8/10^11 :=
  close_row 696 (p:=r0696Packed) (d:=r0696Den) (b:=1269) r0696Bits r0696Scale (by decide) r0696S0N2708
#print axioms r0696
end HopfSpec.MixedReport.FrozenRows.RowBatch
