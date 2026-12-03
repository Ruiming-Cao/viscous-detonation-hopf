import Round2uBatch0130P0
import Round2uBatch0130P1
import Round2uBatch0130P2
import Round2uBatch0130P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0130S0N1536 : Budget r0130Packed 130 r0130Den 0 1536 4183 := @join r0130Packed 130 r0130Den 0 768 768 1943 2240 r0130Part0 r0130Part1
private theorem r0130S1536N1172 : Budget r0130Packed 130 r0130Den 1536 1172 2446 := @join r0130Packed 130 r0130Den 1536 768 404 2420 26 r0130Part2 r0130Part3
private theorem r0130S0N2708 : Budget r0130Packed 130 r0130Den 0 2708 6629 := @join r0130Packed 130 r0130Den 0 1536 1172 4183 2446 r0130S0N1536 r0130S1536N1172
theorem r0130 : (∑ j : Row, |coeff 130 j|) ≤ 8/10^11 :=
  close_row 130 (p:=r0130Packed) (d:=r0130Den) (b:=6629) r0130Bits r0130Scale (by decide) r0130S0N2708
#print axioms r0130
end HopfSpec.MixedReport.FrozenRows.RowBatch
