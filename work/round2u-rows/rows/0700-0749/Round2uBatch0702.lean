import Round2uBatch0702P0
import Round2uBatch0702P1
import Round2uBatch0702P2
import Round2uBatch0702P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0702S0N1536 : Budget r0702Packed 702 r0702Den 0 1536 2638 := @join r0702Packed 702 r0702Den 0 768 768 280 2358 r0702Part0 r0702Part1
private theorem r0702S1536N1172 : Budget r0702Packed 702 r0702Den 1536 1172 2394 := @join r0702Packed 702 r0702Den 1536 768 404 2369 25 r0702Part2 r0702Part3
private theorem r0702S0N2708 : Budget r0702Packed 702 r0702Den 0 2708 5032 := @join r0702Packed 702 r0702Den 0 1536 1172 2638 2394 r0702S0N1536 r0702S1536N1172
theorem r0702 : (∑ j : Row, |coeff 702 j|) ≤ 8/10^11 :=
  close_row 702 (p:=r0702Packed) (d:=r0702Den) (b:=5032) r0702Bits r0702Scale (by decide) r0702S0N2708
#print axioms r0702
end HopfSpec.MixedReport.FrozenRows.RowBatch
