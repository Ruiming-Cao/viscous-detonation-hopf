import Round2uBatch0654P0
import Round2uBatch0654P1
import Round2uBatch0654P2
import Round2uBatch0654P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0654S0N1536 : Budget r0654Packed 654 r0654Den 0 1536 2715 := @join r0654Packed 654 r0654Den 0 768 768 403 2312 r0654Part0 r0654Part1
private theorem r0654S1536N1172 : Budget r0654Packed 654 r0654Den 1536 1172 2155 := @join r0654Packed 654 r0654Den 1536 768 404 2130 25 r0654Part2 r0654Part3
private theorem r0654S0N2708 : Budget r0654Packed 654 r0654Den 0 2708 4870 := @join r0654Packed 654 r0654Den 0 1536 1172 2715 2155 r0654S0N1536 r0654S1536N1172
theorem r0654 : (∑ j : Row, |coeff 654 j|) ≤ 8/10^11 :=
  close_row 654 (p:=r0654Packed) (d:=r0654Den) (b:=4870) r0654Bits r0654Scale (by decide) r0654S0N2708
#print axioms r0654
end HopfSpec.MixedReport.FrozenRows.RowBatch
