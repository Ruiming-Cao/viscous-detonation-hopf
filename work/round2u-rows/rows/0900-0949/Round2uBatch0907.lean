import Round2uBatch0907P0
import Round2uBatch0907P1
import Round2uBatch0907P2
import Round2uBatch0907P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0907S0N1536 : Budget r0907Packed 907 r0907Den 0 1536 739 := @join r0907Packed 907 r0907Den 0 768 768 48 691 r0907Part0 r0907Part1
private theorem r0907S1536N1172 : Budget r0907Packed 907 r0907Den 1536 1172 755 := @join r0907Packed 907 r0907Den 1536 768 404 730 25 r0907Part2 r0907Part3
private theorem r0907S0N2708 : Budget r0907Packed 907 r0907Den 0 2708 1494 := @join r0907Packed 907 r0907Den 0 1536 1172 739 755 r0907S0N1536 r0907S1536N1172
theorem r0907 : (∑ j : Row, |coeff 907 j|) ≤ 8/10^11 :=
  close_row 907 (p:=r0907Packed) (d:=r0907Den) (b:=1494) r0907Bits r0907Scale (by decide) r0907S0N2708
#print axioms r0907
end HopfSpec.MixedReport.FrozenRows.RowBatch
