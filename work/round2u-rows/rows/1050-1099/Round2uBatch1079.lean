import Round2uBatch1079P0
import Round2uBatch1079P1
import Round2uBatch1079P2
import Round2uBatch1079P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1079S0N1536 : Budget r1079Packed 1079 r1079Den 0 1536 592 := @join r1079Packed 1079 r1079Den 0 768 768 48 544 r1079Part0 r1079Part1
private theorem r1079S1536N1172 : Budget r1079Packed 1079 r1079Den 1536 1172 835 := @join r1079Packed 1079 r1079Den 1536 768 404 810 25 r1079Part2 r1079Part3
private theorem r1079S0N2708 : Budget r1079Packed 1079 r1079Den 0 2708 1427 := @join r1079Packed 1079 r1079Den 0 1536 1172 592 835 r1079S0N1536 r1079S1536N1172
theorem r1079 : (∑ j : Row, |coeff 1079 j|) ≤ 8/10^11 :=
  close_row 1079 (p:=r1079Packed) (d:=r1079Den) (b:=1427) r1079Bits r1079Scale (by decide) r1079S0N2708
#print axioms r1079
end HopfSpec.MixedReport.FrozenRows.RowBatch
