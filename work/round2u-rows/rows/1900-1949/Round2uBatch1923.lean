import Round2uBatch1923P0
import Round2uBatch1923P1
import Round2uBatch1923P2
import Round2uBatch1923P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1923S0N1536 : Budget r1923Packed 1923 r1923Den 0 1536 96 := @join r1923Packed 1923 r1923Den 0 768 768 48 48 r1923Part0 r1923Part1
private theorem r1923S1536N1172 : Budget r1923Packed 1923 r1923Den 1536 1172 412 := @join r1923Packed 1923 r1923Den 1536 768 404 387 25 r1923Part2 r1923Part3
private theorem r1923S0N2708 : Budget r1923Packed 1923 r1923Den 0 2708 508 := @join r1923Packed 1923 r1923Den 0 1536 1172 96 412 r1923S0N1536 r1923S1536N1172
theorem r1923 : (∑ j : Row, |coeff 1923 j|) ≤ 8/10^11 :=
  close_row 1923 (p:=r1923Packed) (d:=r1923Den) (b:=508) r1923Bits r1923Scale (by decide) r1923S0N2708
#print axioms r1923
end HopfSpec.MixedReport.FrozenRows.RowBatch
