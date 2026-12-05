import Round2uBatch1387P0
import Round2uBatch1387P1
import Round2uBatch1387P2
import Round2uBatch1387P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1387S0N1536 : Budget r1387Packed 1387 r1387Den 0 1536 280 := @join r1387Packed 1387 r1387Den 0 768 768 48 232 r1387Part0 r1387Part1
private theorem r1387S1536N1172 : Budget r1387Packed 1387 r1387Den 1536 1172 789 := @join r1387Packed 1387 r1387Den 1536 768 404 764 25 r1387Part2 r1387Part3
private theorem r1387S0N2708 : Budget r1387Packed 1387 r1387Den 0 2708 1069 := @join r1387Packed 1387 r1387Den 0 1536 1172 280 789 r1387S0N1536 r1387S1536N1172
theorem r1387 : (∑ j : Row, |coeff 1387 j|) ≤ 8/10^11 :=
  close_row 1387 (p:=r1387Packed) (d:=r1387Den) (b:=1069) r1387Bits r1387Scale (by decide) r1387S0N2708
#print axioms r1387
end HopfSpec.MixedReport.FrozenRows.RowBatch
