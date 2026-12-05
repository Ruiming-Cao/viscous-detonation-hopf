import Round2uBatch0820P0
import Round2uBatch0820P1
import Round2uBatch0820P2
import Round2uBatch0820P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0820S0N1536 : Budget r0820Packed 820 r0820Den 0 1536 588 := @join r0820Packed 820 r0820Den 0 768 768 48 540 r0820Part0 r0820Part1
private theorem r0820S1536N1172 : Budget r0820Packed 820 r0820Den 1536 1172 595 := @join r0820Packed 820 r0820Den 1536 768 404 570 25 r0820Part2 r0820Part3
private theorem r0820S0N2708 : Budget r0820Packed 820 r0820Den 0 2708 1183 := @join r0820Packed 820 r0820Den 0 1536 1172 588 595 r0820S0N1536 r0820S1536N1172
theorem r0820 : (∑ j : Row, |coeff 820 j|) ≤ 8/10^11 :=
  close_row 820 (p:=r0820Packed) (d:=r0820Den) (b:=1183) r0820Bits r0820Scale (by decide) r0820S0N2708
#print axioms r0820
end HopfSpec.MixedReport.FrozenRows.RowBatch
