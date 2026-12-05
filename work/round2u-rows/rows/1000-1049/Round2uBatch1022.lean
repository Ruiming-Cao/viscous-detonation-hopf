import Round2uBatch1022P0
import Round2uBatch1022P1
import Round2uBatch1022P2
import Round2uBatch1022P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1022S0N1536 : Budget r1022Packed 1022 r1022Den 0 1536 1664 := @join r1022Packed 1022 r1022Den 0 768 768 48 1616 r1022Part0 r1022Part1
private theorem r1022S1536N1172 : Budget r1022Packed 1022 r1022Den 1536 1172 2258 := @join r1022Packed 1022 r1022Den 1536 768 404 2233 25 r1022Part2 r1022Part3
private theorem r1022S0N2708 : Budget r1022Packed 1022 r1022Den 0 2708 3922 := @join r1022Packed 1022 r1022Den 0 1536 1172 1664 2258 r1022S0N1536 r1022S1536N1172
theorem r1022 : (∑ j : Row, |coeff 1022 j|) ≤ 8/10^11 :=
  close_row 1022 (p:=r1022Packed) (d:=r1022Den) (b:=3922) r1022Bits r1022Scale (by decide) r1022S0N2708
#print axioms r1022
end HopfSpec.MixedReport.FrozenRows.RowBatch
