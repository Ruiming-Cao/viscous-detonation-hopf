import Round2uBatch1467P0
import Round2uBatch1467P1
import Round2uBatch1467P2
import Round2uBatch1467P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1467S0N1536 : Budget r1467Packed 1467 r1467Den 0 1536 176 := @join r1467Packed 1467 r1467Den 0 768 768 48 128 r1467Part0 r1467Part1
private theorem r1467S1536N1172 : Budget r1467Packed 1467 r1467Den 1536 1172 820 := @join r1467Packed 1467 r1467Den 1536 768 404 795 25 r1467Part2 r1467Part3
private theorem r1467S0N2708 : Budget r1467Packed 1467 r1467Den 0 2708 996 := @join r1467Packed 1467 r1467Den 0 1536 1172 176 820 r1467S0N1536 r1467S1536N1172
theorem r1467 : (∑ j : Row, |coeff 1467 j|) ≤ 8/10^11 :=
  close_row 1467 (p:=r1467Packed) (d:=r1467Den) (b:=996) r1467Bits r1467Scale (by decide) r1467S0N2708
#print axioms r1467
end HopfSpec.MixedReport.FrozenRows.RowBatch
