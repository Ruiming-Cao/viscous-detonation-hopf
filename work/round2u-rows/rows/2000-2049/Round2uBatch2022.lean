import Round2uBatch2022P0
import Round2uBatch2022P1
import Round2uBatch2022P2
import Round2uBatch2022P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2022S0N1536 : Budget r2022Packed 2022 r2022Den 0 1536 96 := @join r2022Packed 2022 r2022Den 0 768 768 48 48 r2022Part0 r2022Part1
private theorem r2022S1536N1172 : Budget r2022Packed 2022 r2022Den 1536 1172 740 := @join r2022Packed 2022 r2022Den 1536 768 404 715 25 r2022Part2 r2022Part3
private theorem r2022S0N2708 : Budget r2022Packed 2022 r2022Den 0 2708 836 := @join r2022Packed 2022 r2022Den 0 1536 1172 96 740 r2022S0N1536 r2022S1536N1172
theorem r2022 : (∑ j : Row, |coeff 2022 j|) ≤ 8/10^11 :=
  close_row 2022 (p:=r2022Packed) (d:=r2022Den) (b:=836) r2022Bits r2022Scale (by decide) r2022S0N2708
#print axioms r2022
end HopfSpec.MixedReport.FrozenRows.RowBatch
