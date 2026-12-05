import Round2uBatch1198P0
import Round2uBatch1198P1
import Round2uBatch1198P2
import Round2uBatch1198P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1198S0N1536 : Budget r1198Packed 1198 r1198Den 0 1536 1147 := @join r1198Packed 1198 r1198Den 0 768 768 48 1099 r1198Part0 r1198Part1
private theorem r1198S1536N1172 : Budget r1198Packed 1198 r1198Den 1536 1172 2272 := @join r1198Packed 1198 r1198Den 1536 768 404 2246 26 r1198Part2 r1198Part3
private theorem r1198S0N2708 : Budget r1198Packed 1198 r1198Den 0 2708 3419 := @join r1198Packed 1198 r1198Den 0 1536 1172 1147 2272 r1198S0N1536 r1198S1536N1172
theorem r1198 : (∑ j : Row, |coeff 1198 j|) ≤ 8/10^11 :=
  close_row 1198 (p:=r1198Packed) (d:=r1198Den) (b:=3419) r1198Bits r1198Scale (by decide) r1198S0N2708
#print axioms r1198
end HopfSpec.MixedReport.FrozenRows.RowBatch
