import Round2uBatch2469P0
import Round2uBatch2469P1
import Round2uBatch2469P2
import Round2uBatch2469P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2469S0N1536 : Budget r2469Packed 2469 r2469Den 0 1536 96 := @join r2469Packed 2469 r2469Den 0 768 768 48 48 r2469Part0 r2469Part1
private theorem r2469S1536N1172 : Budget r2469Packed 2469 r2469Den 1536 1172 3351 := @join r2469Packed 2469 r2469Den 1536 768 404 48 3303 r2469Part2 r2469Part3
private theorem r2469S0N2708 : Budget r2469Packed 2469 r2469Den 0 2708 3447 := @join r2469Packed 2469 r2469Den 0 1536 1172 96 3351 r2469S0N1536 r2469S1536N1172
theorem r2469 : (∑ j : Row, |coeff 2469 j|) ≤ 8/10^11 :=
  close_row 2469 (p:=r2469Packed) (d:=r2469Den) (b:=3447) r2469Bits r2469Scale (by decide) r2469S0N2708
#print axioms r2469
end HopfSpec.MixedReport.FrozenRows.RowBatch
