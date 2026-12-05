import Round2uBatch1949P0
import Round2uBatch1949P1
import Round2uBatch1949P2
import Round2uBatch1949P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1949S0N1536 : Budget r1949Packed 1949 r1949Den 0 1536 96 := @join r1949Packed 1949 r1949Den 0 768 768 48 48 r1949Part0 r1949Part1
private theorem r1949S1536N1172 : Budget r1949Packed 1949 r1949Den 1536 1172 608 := @join r1949Packed 1949 r1949Den 1536 768 404 583 25 r1949Part2 r1949Part3
private theorem r1949S0N2708 : Budget r1949Packed 1949 r1949Den 0 2708 704 := @join r1949Packed 1949 r1949Den 0 1536 1172 96 608 r1949S0N1536 r1949S1536N1172
theorem r1949 : (∑ j : Row, |coeff 1949 j|) ≤ 8/10^11 :=
  close_row 1949 (p:=r1949Packed) (d:=r1949Den) (b:=704) r1949Bits r1949Scale (by decide) r1949S0N2708
#print axioms r1949
end HopfSpec.MixedReport.FrozenRows.RowBatch
