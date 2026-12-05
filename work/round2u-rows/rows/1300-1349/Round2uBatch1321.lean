import Round2uBatch1321P0
import Round2uBatch1321P1
import Round2uBatch1321P2
import Round2uBatch1321P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1321S0N1536 : Budget r1321Packed 1321 r1321Den 0 1536 519 := @join r1321Packed 1321 r1321Den 0 768 768 48 471 r1321Part0 r1321Part1
private theorem r1321S1536N1172 : Budget r1321Packed 1321 r1321Den 1536 1172 1411 := @join r1321Packed 1321 r1321Den 1536 768 404 1386 25 r1321Part2 r1321Part3
private theorem r1321S0N2708 : Budget r1321Packed 1321 r1321Den 0 2708 1930 := @join r1321Packed 1321 r1321Den 0 1536 1172 519 1411 r1321S0N1536 r1321S1536N1172
theorem r1321 : (∑ j : Row, |coeff 1321 j|) ≤ 8/10^11 :=
  close_row 1321 (p:=r1321Packed) (d:=r1321Den) (b:=1930) r1321Bits r1321Scale (by decide) r1321S0N2708
#print axioms r1321
end HopfSpec.MixedReport.FrozenRows.RowBatch
