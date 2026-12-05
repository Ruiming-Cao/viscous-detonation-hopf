import Round2uBatch1345P0
import Round2uBatch1345P1
import Round2uBatch1345P2
import Round2uBatch1345P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1345S0N1536 : Budget r1345Packed 1345 r1345Den 0 1536 493 := @join r1345Packed 1345 r1345Den 0 768 768 48 445 r1345Part0 r1345Part1
private theorem r1345S1536N1172 : Budget r1345Packed 1345 r1345Den 1536 1172 1344 := @join r1345Packed 1345 r1345Den 1536 768 404 1319 25 r1345Part2 r1345Part3
private theorem r1345S0N2708 : Budget r1345Packed 1345 r1345Den 0 2708 1837 := @join r1345Packed 1345 r1345Den 0 1536 1172 493 1344 r1345S0N1536 r1345S1536N1172
theorem r1345 : (∑ j : Row, |coeff 1345 j|) ≤ 8/10^11 :=
  close_row 1345 (p:=r1345Packed) (d:=r1345Den) (b:=1837) r1345Bits r1345Scale (by decide) r1345S0N2708
#print axioms r1345
end HopfSpec.MixedReport.FrozenRows.RowBatch
