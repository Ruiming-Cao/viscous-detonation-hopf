import Round2uBatch1749P0
import Round2uBatch1749P1
import Round2uBatch1749P2
import Round2uBatch1749P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1749S0N1536 : Budget r1749Packed 1749 r1749Den 0 1536 96 := @join r1749Packed 1749 r1749Den 0 768 768 48 48 r1749Part0 r1749Part1
private theorem r1749S1536N1172 : Budget r1749Packed 1749 r1749Den 1536 1172 990 := @join r1749Packed 1749 r1749Den 1536 768 404 965 25 r1749Part2 r1749Part3
private theorem r1749S0N2708 : Budget r1749Packed 1749 r1749Den 0 2708 1086 := @join r1749Packed 1749 r1749Den 0 1536 1172 96 990 r1749S0N1536 r1749S1536N1172
theorem r1749 : (∑ j : Row, |coeff 1749 j|) ≤ 8/10^11 :=
  close_row 1749 (p:=r1749Packed) (d:=r1749Den) (b:=1086) r1749Bits r1749Scale (by decide) r1749S0N2708
#print axioms r1749
end HopfSpec.MixedReport.FrozenRows.RowBatch
