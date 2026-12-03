import Round2uBatch0469P0
import Round2uBatch0469P1
import Round2uBatch0469P2
import Round2uBatch0469P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0469S0N1536 : Budget r0469Packed 469 r0469Den 0 1536 1869 := @join r0469Packed 469 r0469Den 0 768 768 552 1317 r0469Part0 r0469Part1
private theorem r0469S1536N1172 : Budget r0469Packed 469 r0469Den 1536 1172 1347 := @join r0469Packed 469 r0469Den 1536 768 404 1322 25 r0469Part2 r0469Part3
private theorem r0469S0N2708 : Budget r0469Packed 469 r0469Den 0 2708 3216 := @join r0469Packed 469 r0469Den 0 1536 1172 1869 1347 r0469S0N1536 r0469S1536N1172
theorem r0469 : (∑ j : Row, |coeff 469 j|) ≤ 8/10^11 :=
  close_row 469 (p:=r0469Packed) (d:=r0469Den) (b:=3216) r0469Bits r0469Scale (by decide) r0469S0N2708
#print axioms r0469
end HopfSpec.MixedReport.FrozenRows.RowBatch
