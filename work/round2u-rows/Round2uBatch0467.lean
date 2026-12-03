import Round2uBatch0467P0
import Round2uBatch0467P1
import Round2uBatch0467P2
import Round2uBatch0467P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0467S0N1536 : Budget r0467Packed 467 r0467Den 0 1536 1146 := @join r0467Packed 467 r0467Den 0 768 768 366 780 r0467Part0 r0467Part1
private theorem r0467S1536N1172 : Budget r0467Packed 467 r0467Den 1536 1172 771 := @join r0467Packed 467 r0467Den 1536 768 404 746 25 r0467Part2 r0467Part3
private theorem r0467S0N2708 : Budget r0467Packed 467 r0467Den 0 2708 1917 := @join r0467Packed 467 r0467Den 0 1536 1172 1146 771 r0467S0N1536 r0467S1536N1172
theorem r0467 : (∑ j : Row, |coeff 467 j|) ≤ 8/10^11 :=
  close_row 467 (p:=r0467Packed) (d:=r0467Den) (b:=1917) r0467Bits r0467Scale (by decide) r0467S0N2708
#print axioms r0467
end HopfSpec.MixedReport.FrozenRows.RowBatch
