import Round2uBatch1953P0
import Round2uBatch1953P1
import Round2uBatch1953P2
import Round2uBatch1953P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1953S0N1536 : Budget r1953Packed 1953 r1953Den 0 1536 96 := @join r1953Packed 1953 r1953Den 0 768 768 48 48 r1953Part0 r1953Part1
private theorem r1953S1536N1172 : Budget r1953Packed 1953 r1953Den 1536 1172 522 := @join r1953Packed 1953 r1953Den 1536 768 404 497 25 r1953Part2 r1953Part3
private theorem r1953S0N2708 : Budget r1953Packed 1953 r1953Den 0 2708 618 := @join r1953Packed 1953 r1953Den 0 1536 1172 96 522 r1953S0N1536 r1953S1536N1172
theorem r1953 : (∑ j : Row, |coeff 1953 j|) ≤ 8/10^11 :=
  close_row 1953 (p:=r1953Packed) (d:=r1953Den) (b:=618) r1953Bits r1953Scale (by decide) r1953S0N2708
#print axioms r1953
end HopfSpec.MixedReport.FrozenRows.RowBatch
