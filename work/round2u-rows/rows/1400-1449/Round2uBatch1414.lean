import Round2uBatch1414P0
import Round2uBatch1414P1
import Round2uBatch1414P2
import Round2uBatch1414P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1414S0N1536 : Budget r1414Packed 1414 r1414Den 0 1536 492 := @join r1414Packed 1414 r1414Den 0 768 768 48 444 r1414Part0 r1414Part1
private theorem r1414S1536N1172 : Budget r1414Packed 1414 r1414Den 1536 1172 2287 := @join r1414Packed 1414 r1414Den 1536 768 404 2262 25 r1414Part2 r1414Part3
private theorem r1414S0N2708 : Budget r1414Packed 1414 r1414Den 0 2708 2779 := @join r1414Packed 1414 r1414Den 0 1536 1172 492 2287 r1414S0N1536 r1414S1536N1172
theorem r1414 : (∑ j : Row, |coeff 1414 j|) ≤ 8/10^11 :=
  close_row 1414 (p:=r1414Packed) (d:=r1414Den) (b:=2779) r1414Bits r1414Scale (by decide) r1414S0N2708
#print axioms r1414
end HopfSpec.MixedReport.FrozenRows.RowBatch
