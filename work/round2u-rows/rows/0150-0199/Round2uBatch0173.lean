import Round2uBatch0173P0
import Round2uBatch0173P1
import Round2uBatch0173P2
import Round2uBatch0173P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0173S0N1536 : Budget r0173Packed 173 r0173Den 0 1536 2260 := @join r0173Packed 173 r0173Den 0 768 768 1004 1256 r0173Part0 r0173Part1
private theorem r0173S1536N1172 : Budget r0173Packed 173 r0173Den 1536 1172 1422 := @join r0173Packed 173 r0173Den 1536 768 404 1397 25 r0173Part2 r0173Part3
private theorem r0173S0N2708 : Budget r0173Packed 173 r0173Den 0 2708 3682 := @join r0173Packed 173 r0173Den 0 1536 1172 2260 1422 r0173S0N1536 r0173S1536N1172
theorem r0173 : (∑ j : Row, |coeff 173 j|) ≤ 8/10^11 :=
  close_row 173 (p:=r0173Packed) (d:=r0173Den) (b:=3682) r0173Bits r0173Scale (by decide) r0173S0N2708
#print axioms r0173
end HopfSpec.MixedReport.FrozenRows.RowBatch
