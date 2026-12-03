import Round2uBatch0245P0
import Round2uBatch0245P1
import Round2uBatch0245P2
import Round2uBatch0245P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0245S0N1536 : Budget r0245Packed 245 r0245Den 0 1536 2220 := @join r0245Packed 245 r0245Den 0 768 768 885 1335 r0245Part0 r0245Part1
private theorem r0245S1536N1172 : Budget r0245Packed 245 r0245Den 1536 1172 1357 := @join r0245Packed 245 r0245Den 1536 768 404 1332 25 r0245Part2 r0245Part3
private theorem r0245S0N2708 : Budget r0245Packed 245 r0245Den 0 2708 3577 := @join r0245Packed 245 r0245Den 0 1536 1172 2220 1357 r0245S0N1536 r0245S1536N1172
theorem r0245 : (∑ j : Row, |coeff 245 j|) ≤ 8/10^11 :=
  close_row 245 (p:=r0245Packed) (d:=r0245Den) (b:=3577) r0245Bits r0245Scale (by decide) r0245S0N2708
#print axioms r0245
end HopfSpec.MixedReport.FrozenRows.RowBatch
