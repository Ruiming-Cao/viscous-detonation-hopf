import Round2uBatch1325P0
import Round2uBatch1325P1
import Round2uBatch1325P2
import Round2uBatch1325P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1325S0N1536 : Budget r1325Packed 1325 r1325Den 0 1536 464 := @join r1325Packed 1325 r1325Den 0 768 768 48 416 r1325Part0 r1325Part1
private theorem r1325S1536N1172 : Budget r1325Packed 1325 r1325Den 1536 1172 1414 := @join r1325Packed 1325 r1325Den 1536 768 404 1389 25 r1325Part2 r1325Part3
private theorem r1325S0N2708 : Budget r1325Packed 1325 r1325Den 0 2708 1878 := @join r1325Packed 1325 r1325Den 0 1536 1172 464 1414 r1325S0N1536 r1325S1536N1172
theorem r1325 : (∑ j : Row, |coeff 1325 j|) ≤ 8/10^11 :=
  close_row 1325 (p:=r1325Packed) (d:=r1325Den) (b:=1878) r1325Bits r1325Scale (by decide) r1325S0N2708
#print axioms r1325
end HopfSpec.MixedReport.FrozenRows.RowBatch
