import Round2uBatch1808P0
import Round2uBatch1808P1
import Round2uBatch1808P2
import Round2uBatch1808P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1808S0N1536 : Budget r1808Packed 1808 r1808Den 0 1536 96 := @join r1808Packed 1808 r1808Den 0 768 768 48 48 r1808Part0 r1808Part1
private theorem r1808S1536N1172 : Budget r1808Packed 1808 r1808Den 1536 1172 395 := @join r1808Packed 1808 r1808Den 1536 768 404 370 25 r1808Part2 r1808Part3
private theorem r1808S0N2708 : Budget r1808Packed 1808 r1808Den 0 2708 491 := @join r1808Packed 1808 r1808Den 0 1536 1172 96 395 r1808S0N1536 r1808S1536N1172
theorem r1808 : (∑ j : Row, |coeff 1808 j|) ≤ 8/10^11 :=
  close_row 1808 (p:=r1808Packed) (d:=r1808Den) (b:=491) r1808Bits r1808Scale (by decide) r1808S0N2708
#print axioms r1808
end HopfSpec.MixedReport.FrozenRows.RowBatch
