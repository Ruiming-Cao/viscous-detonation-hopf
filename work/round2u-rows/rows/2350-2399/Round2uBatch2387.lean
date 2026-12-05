import Round2uBatch2387P0
import Round2uBatch2387P1
import Round2uBatch2387P2
import Round2uBatch2387P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2387S0N1536 : Budget r2387Packed 2387 r2387Den 0 1536 96 := @join r2387Packed 2387 r2387Den 0 768 768 48 48 r2387Part0 r2387Part1
private theorem r2387S1536N1172 : Budget r2387Packed 2387 r2387Den 1536 1172 489 := @join r2387Packed 2387 r2387Den 1536 768 404 48 441 r2387Part2 r2387Part3
private theorem r2387S0N2708 : Budget r2387Packed 2387 r2387Den 0 2708 585 := @join r2387Packed 2387 r2387Den 0 1536 1172 96 489 r2387S0N1536 r2387S1536N1172
theorem r2387 : (∑ j : Row, |coeff 2387 j|) ≤ 8/10^11 :=
  close_row 2387 (p:=r2387Packed) (d:=r2387Den) (b:=585) r2387Bits r2387Scale (by decide) r2387S0N2708
#print axioms r2387
end HopfSpec.MixedReport.FrozenRows.RowBatch
