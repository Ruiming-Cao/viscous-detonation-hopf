import Round2uBatch0761P0
import Round2uBatch0761P1
import Round2uBatch0761P2
import Round2uBatch0761P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0761S0N1536 : Budget r0761Packed 761 r0761Den 0 1536 1465 := @join r0761Packed 761 r0761Den 0 768 768 71 1394 r0761Part0 r0761Part1
private theorem r0761S1536N1172 : Budget r0761Packed 761 r0761Den 1536 1172 1388 := @join r0761Packed 761 r0761Den 1536 768 404 1363 25 r0761Part2 r0761Part3
private theorem r0761S0N2708 : Budget r0761Packed 761 r0761Den 0 2708 2853 := @join r0761Packed 761 r0761Den 0 1536 1172 1465 1388 r0761S0N1536 r0761S1536N1172
theorem r0761 : (∑ j : Row, |coeff 761 j|) ≤ 8/10^11 :=
  close_row 761 (p:=r0761Packed) (d:=r0761Den) (b:=2853) r0761Bits r0761Scale (by decide) r0761S0N2708
#print axioms r0761
end HopfSpec.MixedReport.FrozenRows.RowBatch
