import Round2uBatch0968P0
import Round2uBatch0968P1
import Round2uBatch0968P2
import Round2uBatch0968P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0968S0N1536 : Budget r0968Packed 968 r0968Den 0 1536 481 := @join r0968Packed 968 r0968Den 0 768 768 48 433 r0968Part0 r0968Part1
private theorem r0968S1536N1172 : Budget r0968Packed 968 r0968Den 1536 1172 623 := @join r0968Packed 968 r0968Den 1536 768 404 598 25 r0968Part2 r0968Part3
private theorem r0968S0N2708 : Budget r0968Packed 968 r0968Den 0 2708 1104 := @join r0968Packed 968 r0968Den 0 1536 1172 481 623 r0968S0N1536 r0968S1536N1172
theorem r0968 : (∑ j : Row, |coeff 968 j|) ≤ 8/10^11 :=
  close_row 968 (p:=r0968Packed) (d:=r0968Den) (b:=1104) r0968Bits r0968Scale (by decide) r0968S0N2708
#print axioms r0968
end HopfSpec.MixedReport.FrozenRows.RowBatch
