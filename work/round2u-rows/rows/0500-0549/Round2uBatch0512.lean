import Round2uBatch0512P0
import Round2uBatch0512P1
import Round2uBatch0512P2
import Round2uBatch0512P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0512S0N1536 : Budget r0512Packed 512 r0512Den 0 1536 782 := @join r0512Packed 512 r0512Den 0 768 768 220 562 r0512Part0 r0512Part1
private theorem r0512S1536N1172 : Budget r0512Packed 512 r0512Den 1536 1172 598 := @join r0512Packed 512 r0512Den 1536 768 404 573 25 r0512Part2 r0512Part3
private theorem r0512S0N2708 : Budget r0512Packed 512 r0512Den 0 2708 1380 := @join r0512Packed 512 r0512Den 0 1536 1172 782 598 r0512S0N1536 r0512S1536N1172
theorem r0512 : (∑ j : Row, |coeff 512 j|) ≤ 8/10^11 :=
  close_row 512 (p:=r0512Packed) (d:=r0512Den) (b:=1380) r0512Bits r0512Scale (by decide) r0512S0N2708
#print axioms r0512
end HopfSpec.MixedReport.FrozenRows.RowBatch
