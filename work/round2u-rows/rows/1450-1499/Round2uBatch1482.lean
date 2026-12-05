import Round2uBatch1482P0
import Round2uBatch1482P1
import Round2uBatch1482P2
import Round2uBatch1482P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1482S0N1536 : Budget r1482Packed 1482 r1482Den 0 1536 266 := @join r1482Packed 1482 r1482Den 0 768 768 48 218 r1482Part0 r1482Part1
private theorem r1482S1536N1172 : Budget r1482Packed 1482 r1482Den 1536 1172 2248 := @join r1482Packed 1482 r1482Den 1536 768 404 2223 25 r1482Part2 r1482Part3
private theorem r1482S0N2708 : Budget r1482Packed 1482 r1482Den 0 2708 2514 := @join r1482Packed 1482 r1482Den 0 1536 1172 266 2248 r1482S0N1536 r1482S1536N1172
theorem r1482 : (∑ j : Row, |coeff 1482 j|) ≤ 8/10^11 :=
  close_row 1482 (p:=r1482Packed) (d:=r1482Den) (b:=2514) r1482Bits r1482Scale (by decide) r1482S0N2708
#print axioms r1482
end HopfSpec.MixedReport.FrozenRows.RowBatch
