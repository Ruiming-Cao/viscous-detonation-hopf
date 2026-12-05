import Round2uBatch2467P0
import Round2uBatch2467P1
import Round2uBatch2467P2
import Round2uBatch2467P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2467S0N1536 : Budget r2467Packed 2467 r2467Den 0 1536 96 := @join r2467Packed 2467 r2467Den 0 768 768 48 48 r2467Part0 r2467Part1
private theorem r2467S1536N1172 : Budget r2467Packed 2467 r2467Den 1536 1172 1623 := @join r2467Packed 2467 r2467Den 1536 768 404 48 1575 r2467Part2 r2467Part3
private theorem r2467S0N2708 : Budget r2467Packed 2467 r2467Den 0 2708 1719 := @join r2467Packed 2467 r2467Den 0 1536 1172 96 1623 r2467S0N1536 r2467S1536N1172
theorem r2467 : (∑ j : Row, |coeff 2467 j|) ≤ 8/10^11 :=
  close_row 2467 (p:=r2467Packed) (d:=r2467Den) (b:=1719) r2467Bits r2467Scale (by decide) r2467S0N2708
#print axioms r2467
end HopfSpec.MixedReport.FrozenRows.RowBatch
