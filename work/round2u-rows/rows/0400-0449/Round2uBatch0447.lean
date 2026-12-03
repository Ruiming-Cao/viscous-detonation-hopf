import Round2uBatch0447P0
import Round2uBatch0447P1
import Round2uBatch0447P2
import Round2uBatch0447P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0447S0N1536 : Budget r0447Packed 447 r0447Den 0 1536 1070 := @join r0447Packed 447 r0447Den 0 768 768 381 689 r0447Part0 r0447Part1
private theorem r0447S1536N1172 : Budget r0447Packed 447 r0447Den 1536 1172 761 := @join r0447Packed 447 r0447Den 1536 768 404 736 25 r0447Part2 r0447Part3
private theorem r0447S0N2708 : Budget r0447Packed 447 r0447Den 0 2708 1831 := @join r0447Packed 447 r0447Den 0 1536 1172 1070 761 r0447S0N1536 r0447S1536N1172
theorem r0447 : (∑ j : Row, |coeff 447 j|) ≤ 8/10^11 :=
  close_row 447 (p:=r0447Packed) (d:=r0447Den) (b:=1831) r0447Bits r0447Scale (by decide) r0447S0N2708
#print axioms r0447
end HopfSpec.MixedReport.FrozenRows.RowBatch
