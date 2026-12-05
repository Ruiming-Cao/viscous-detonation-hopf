import Round2uBatch1440P0
import Round2uBatch1440P1
import Round2uBatch1440P2
import Round2uBatch1440P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1440S0N1536 : Budget r1440Packed 1440 r1440Den 0 1536 177 := @join r1440Packed 1440 r1440Den 0 768 768 48 129 r1440Part0 r1440Part1
private theorem r1440S1536N1172 : Budget r1440Packed 1440 r1440Den 1536 1172 612 := @join r1440Packed 1440 r1440Den 1536 768 404 587 25 r1440Part2 r1440Part3
private theorem r1440S0N2708 : Budget r1440Packed 1440 r1440Den 0 2708 789 := @join r1440Packed 1440 r1440Den 0 1536 1172 177 612 r1440S0N1536 r1440S1536N1172
theorem r1440 : (∑ j : Row, |coeff 1440 j|) ≤ 8/10^11 :=
  close_row 1440 (p:=r1440Packed) (d:=r1440Den) (b:=789) r1440Bits r1440Scale (by decide) r1440S0N2708
#print axioms r1440
end HopfSpec.MixedReport.FrozenRows.RowBatch
