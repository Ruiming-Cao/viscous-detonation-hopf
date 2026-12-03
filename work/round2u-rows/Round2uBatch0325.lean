import Round2uBatch0325P0
import Round2uBatch0325P1
import Round2uBatch0325P2
import Round2uBatch0325P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0325S0N1536 : Budget r0325Packed 325 r0325Den 0 1536 2053 := @join r0325Packed 325 r0325Den 0 768 768 761 1292 r0325Part0 r0325Part1
private theorem r0325S1536N1172 : Budget r0325Packed 325 r0325Den 1536 1172 1403 := @join r0325Packed 325 r0325Den 1536 768 404 1378 25 r0325Part2 r0325Part3
private theorem r0325S0N2708 : Budget r0325Packed 325 r0325Den 0 2708 3456 := @join r0325Packed 325 r0325Den 0 1536 1172 2053 1403 r0325S0N1536 r0325S1536N1172
theorem r0325 : (∑ j : Row, |coeff 325 j|) ≤ 8/10^11 :=
  close_row 325 (p:=r0325Packed) (d:=r0325Den) (b:=3456) r0325Bits r0325Scale (by decide) r0325S0N2708
#print axioms r0325
end HopfSpec.MixedReport.FrozenRows.RowBatch
