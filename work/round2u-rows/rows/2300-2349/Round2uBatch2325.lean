import Round2uBatch2325P0
import Round2uBatch2325P1
import Round2uBatch2325P2
import Round2uBatch2325P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2325S0N1536 : Budget r2325Packed 2325 r2325Den 0 1536 96 := @join r2325Packed 2325 r2325Den 0 768 768 48 48 r2325Part0 r2325Part1
private theorem r2325S1536N1172 : Budget r2325Packed 2325 r2325Den 1536 1172 310 := @join r2325Packed 2325 r2325Den 1536 768 404 48 262 r2325Part2 r2325Part3
private theorem r2325S0N2708 : Budget r2325Packed 2325 r2325Den 0 2708 406 := @join r2325Packed 2325 r2325Den 0 1536 1172 96 310 r2325S0N1536 r2325S1536N1172
theorem r2325 : (∑ j : Row, |coeff 2325 j|) ≤ 8/10^11 :=
  close_row 2325 (p:=r2325Packed) (d:=r2325Den) (b:=406) r2325Bits r2325Scale (by decide) r2325S0N2708
#print axioms r2325
end HopfSpec.MixedReport.FrozenRows.RowBatch
