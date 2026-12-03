import Round2uBatch0440P0
import Round2uBatch0440P1
import Round2uBatch0440P2
import Round2uBatch0440P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0440S0N1536 : Budget r0440Packed 440 r0440Den 0 1536 813 := @join r0440Packed 440 r0440Den 0 768 768 269 544 r0440Part0 r0440Part1
private theorem r0440S1536N1172 : Budget r0440Packed 440 r0440Den 1536 1172 605 := @join r0440Packed 440 r0440Den 1536 768 404 580 25 r0440Part2 r0440Part3
private theorem r0440S0N2708 : Budget r0440Packed 440 r0440Den 0 2708 1418 := @join r0440Packed 440 r0440Den 0 1536 1172 813 605 r0440S0N1536 r0440S1536N1172
theorem r0440 : (∑ j : Row, |coeff 440 j|) ≤ 8/10^11 :=
  close_row 440 (p:=r0440Packed) (d:=r0440Den) (b:=1418) r0440Bits r0440Scale (by decide) r0440S0N2708
#print axioms r0440
end HopfSpec.MixedReport.FrozenRows.RowBatch
