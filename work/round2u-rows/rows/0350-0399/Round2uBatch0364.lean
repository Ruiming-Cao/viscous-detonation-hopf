import Round2uBatch0364P0
import Round2uBatch0364P1
import Round2uBatch0364P2
import Round2uBatch0364P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0364S0N1536 : Budget r0364Packed 364 r0364Den 0 1536 885 := @join r0364Packed 364 r0364Den 0 768 768 313 572 r0364Part0 r0364Part1
private theorem r0364S1536N1172 : Budget r0364Packed 364 r0364Den 1536 1172 611 := @join r0364Packed 364 r0364Den 1536 768 404 586 25 r0364Part2 r0364Part3
private theorem r0364S0N2708 : Budget r0364Packed 364 r0364Den 0 2708 1496 := @join r0364Packed 364 r0364Den 0 1536 1172 885 611 r0364S0N1536 r0364S1536N1172
theorem r0364 : (∑ j : Row, |coeff 364 j|) ≤ 8/10^11 :=
  close_row 364 (p:=r0364Packed) (d:=r0364Den) (b:=1496) r0364Bits r0364Scale (by decide) r0364S0N2708
#print axioms r0364
end HopfSpec.MixedReport.FrozenRows.RowBatch
