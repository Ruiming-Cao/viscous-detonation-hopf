import Round2uBatch0108P0
import Round2uBatch0108P1
import Round2uBatch0108P2
import Round2uBatch0108P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0108S0N1536 : Budget r0108Packed 108 r0108Den 0 1536 1066 := @join r0108Packed 108 r0108Den 0 768 768 476 590 r0108Part0 r0108Part1
private theorem r0108S1536N1172 : Budget r0108Packed 108 r0108Den 1536 1172 583 := @join r0108Packed 108 r0108Den 1536 768 404 558 25 r0108Part2 r0108Part3
private theorem r0108S0N2708 : Budget r0108Packed 108 r0108Den 0 2708 1649 := @join r0108Packed 108 r0108Den 0 1536 1172 1066 583 r0108S0N1536 r0108S1536N1172
theorem r0108 : (∑ j : Row, |coeff 108 j|) ≤ 8/10^11 :=
  close_row 108 (p:=r0108Packed) (d:=r0108Den) (b:=1649) r0108Bits r0108Scale (by decide) r0108S0N2708
#print axioms r0108
end HopfSpec.MixedReport.FrozenRows.RowBatch
