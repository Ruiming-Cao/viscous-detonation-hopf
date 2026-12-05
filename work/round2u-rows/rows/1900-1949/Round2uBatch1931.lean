import Round2uBatch1931P0
import Round2uBatch1931P1
import Round2uBatch1931P2
import Round2uBatch1931P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1931S0N1536 : Budget r1931Packed 1931 r1931Den 0 1536 96 := @join r1931Packed 1931 r1931Den 0 768 768 48 48 r1931Part0 r1931Part1
private theorem r1931S1536N1172 : Budget r1931Packed 1931 r1931Den 1536 1172 435 := @join r1931Packed 1931 r1931Den 1536 768 404 410 25 r1931Part2 r1931Part3
private theorem r1931S0N2708 : Budget r1931Packed 1931 r1931Den 0 2708 531 := @join r1931Packed 1931 r1931Den 0 1536 1172 96 435 r1931S0N1536 r1931S1536N1172
theorem r1931 : (∑ j : Row, |coeff 1931 j|) ≤ 8/10^11 :=
  close_row 1931 (p:=r1931Packed) (d:=r1931Den) (b:=531) r1931Bits r1931Scale (by decide) r1931S0N2708
#print axioms r1931
end HopfSpec.MixedReport.FrozenRows.RowBatch
