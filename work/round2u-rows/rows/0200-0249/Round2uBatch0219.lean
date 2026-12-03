import Round2uBatch0219P0
import Round2uBatch0219P1
import Round2uBatch0219P2
import Round2uBatch0219P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0219S0N1536 : Budget r0219Packed 219 r0219Den 0 1536 1300 := @join r0219Packed 219 r0219Den 0 768 768 581 719 r0219Part0 r0219Part1
private theorem r0219S1536N1172 : Budget r0219Packed 219 r0219Den 1536 1172 793 := @join r0219Packed 219 r0219Den 1536 768 404 768 25 r0219Part2 r0219Part3
private theorem r0219S0N2708 : Budget r0219Packed 219 r0219Den 0 2708 2093 := @join r0219Packed 219 r0219Den 0 1536 1172 1300 793 r0219S0N1536 r0219S1536N1172
theorem r0219 : (∑ j : Row, |coeff 219 j|) ≤ 8/10^11 :=
  close_row 219 (p:=r0219Packed) (d:=r0219Den) (b:=2093) r0219Bits r0219Scale (by decide) r0219S0N2708
#print axioms r0219
end HopfSpec.MixedReport.FrozenRows.RowBatch
