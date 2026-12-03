import Round2uBatch0022P0
import Round2uBatch0022P1
import Round2uBatch0022P2
import Round2uBatch0022P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0022S0N1536 : Budget r0022Packed 22 r0022Den 0 1536 4395 := @join r0022Packed 22 r0022Den 0 768 768 2242 2153 r0022Part0 r0022Part1
private theorem r0022S1536N1172 : Budget r0022Packed 22 r0022Den 1536 1172 2232 := @join r0022Packed 22 r0022Den 1536 768 404 2207 25 r0022Part2 r0022Part3
private theorem r0022S0N2708 : Budget r0022Packed 22 r0022Den 0 2708 6627 := @join r0022Packed 22 r0022Den 0 1536 1172 4395 2232 r0022S0N1536 r0022S1536N1172
theorem r0022 : (∑ j : Row, |coeff 22 j|) ≤ 8/10^11 :=
  close_row 22 (p:=r0022Packed) (d:=r0022Den) (b:=6627) r0022Bits r0022Scale (by decide) r0022S0N2708
#print axioms r0022
end HopfSpec.MixedReport.FrozenRows.RowBatch
