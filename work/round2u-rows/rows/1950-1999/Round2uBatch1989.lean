import Round2uBatch1989P0
import Round2uBatch1989P1
import Round2uBatch1989P2
import Round2uBatch1989P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1989S0N1536 : Budget r1989Packed 1989 r1989Den 0 1536 96 := @join r1989Packed 1989 r1989Den 0 768 768 48 48 r1989Part0 r1989Part1
private theorem r1989S1536N1172 : Budget r1989Packed 1989 r1989Den 1536 1172 491 := @join r1989Packed 1989 r1989Den 1536 768 404 466 25 r1989Part2 r1989Part3
private theorem r1989S0N2708 : Budget r1989Packed 1989 r1989Den 0 2708 587 := @join r1989Packed 1989 r1989Den 0 1536 1172 96 491 r1989S0N1536 r1989S1536N1172
theorem r1989 : (∑ j : Row, |coeff 1989 j|) ≤ 8/10^11 :=
  close_row 1989 (p:=r1989Packed) (d:=r1989Den) (b:=587) r1989Bits r1989Scale (by decide) r1989S0N2708
#print axioms r1989
end HopfSpec.MixedReport.FrozenRows.RowBatch
