import Round2uBatch2286P0
import Round2uBatch2286P1
import Round2uBatch2286P2
import Round2uBatch2286P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2286S0N1536 : Budget r2286Packed 2286 r2286Den 0 1536 96 := @join r2286Packed 2286 r2286Den 0 768 768 48 48 r2286Part0 r2286Part1
private theorem r2286S1536N1172 : Budget r2286Packed 2286 r2286Den 1536 1172 326 := @join r2286Packed 2286 r2286Den 1536 768 404 130 196 r2286Part2 r2286Part3
private theorem r2286S0N2708 : Budget r2286Packed 2286 r2286Den 0 2708 422 := @join r2286Packed 2286 r2286Den 0 1536 1172 96 326 r2286S0N1536 r2286S1536N1172
theorem r2286 : (∑ j : Row, |coeff 2286 j|) ≤ 8/10^11 :=
  close_row 2286 (p:=r2286Packed) (d:=r2286Den) (b:=422) r2286Bits r2286Scale (by decide) r2286S0N2708
#print axioms r2286
end HopfSpec.MixedReport.FrozenRows.RowBatch
