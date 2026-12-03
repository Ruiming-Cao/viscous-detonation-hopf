import Round2uBatch0502P0
import Round2uBatch0502P1
import Round2uBatch0502P2
import Round2uBatch0502P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0502S0N1536 : Budget r0502Packed 502 r0502Den 0 1536 3265 := @join r0502Packed 502 r0502Den 0 768 768 849 2416 r0502Part0 r0502Part1
private theorem r0502S1536N1172 : Budget r0502Packed 502 r0502Den 1536 1172 2258 := @join r0502Packed 502 r0502Den 1536 768 404 2231 27 r0502Part2 r0502Part3
private theorem r0502S0N2708 : Budget r0502Packed 502 r0502Den 0 2708 5523 := @join r0502Packed 502 r0502Den 0 1536 1172 3265 2258 r0502S0N1536 r0502S1536N1172
theorem r0502 : (∑ j : Row, |coeff 502 j|) ≤ 8/10^11 :=
  close_row 502 (p:=r0502Packed) (d:=r0502Den) (b:=5523) r0502Bits r0502Scale (by decide) r0502S0N2708
#print axioms r0502
end HopfSpec.MixedReport.FrozenRows.RowBatch
