import Round2uBatch0096P0
import Round2uBatch0096P1
import Round2uBatch0096P2
import Round2uBatch0096P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0096S0N1536 : Budget r0096Packed 96 r0096Den 0 1536 1064 := @join r0096Packed 96 r0096Den 0 768 768 480 584 r0096Part0 r0096Part1
private theorem r0096S1536N1172 : Budget r0096Packed 96 r0096Den 1536 1172 564 := @join r0096Packed 96 r0096Den 1536 768 404 539 25 r0096Part2 r0096Part3
private theorem r0096S0N2708 : Budget r0096Packed 96 r0096Den 0 2708 1628 := @join r0096Packed 96 r0096Den 0 1536 1172 1064 564 r0096S0N1536 r0096S1536N1172
theorem r0096 : (∑ j : Row, |coeff 96 j|) ≤ 8/10^11 :=
  close_row 96 (p:=r0096Packed) (d:=r0096Den) (b:=1628) r0096Bits r0096Scale (by decide) r0096S0N2708
#print axioms r0096
end HopfSpec.MixedReport.FrozenRows.RowBatch
