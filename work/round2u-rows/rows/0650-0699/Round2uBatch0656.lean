import Round2uBatch0656P0
import Round2uBatch0656P1
import Round2uBatch0656P2
import Round2uBatch0656P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0656S0N1536 : Budget r0656Packed 656 r0656Den 0 1536 705 := @join r0656Packed 656 r0656Den 0 768 768 129 576 r0656Part0 r0656Part1
private theorem r0656S1536N1172 : Budget r0656Packed 656 r0656Den 1536 1172 631 := @join r0656Packed 656 r0656Den 1536 768 404 606 25 r0656Part2 r0656Part3
private theorem r0656S0N2708 : Budget r0656Packed 656 r0656Den 0 2708 1336 := @join r0656Packed 656 r0656Den 0 1536 1172 705 631 r0656S0N1536 r0656S1536N1172
theorem r0656 : (∑ j : Row, |coeff 656 j|) ≤ 8/10^11 :=
  close_row 656 (p:=r0656Packed) (d:=r0656Den) (b:=1336) r0656Bits r0656Scale (by decide) r0656S0N2708
#print axioms r0656
end HopfSpec.MixedReport.FrozenRows.RowBatch
