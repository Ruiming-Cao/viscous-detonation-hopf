import Round2uBatch2246P0
import Round2uBatch2246P1
import Round2uBatch2246P2
import Round2uBatch2246P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2246S0N1536 : Budget r2246Packed 2246 r2246Den 0 1536 96 := @join r2246Packed 2246 r2246Den 0 768 768 48 48 r2246Part0 r2246Part1
private theorem r2246S1536N1172 : Budget r2246Packed 2246 r2246Den 1536 1172 320 := @join r2246Packed 2246 r2246Den 1536 768 404 245 75 r2246Part2 r2246Part3
private theorem r2246S0N2708 : Budget r2246Packed 2246 r2246Den 0 2708 416 := @join r2246Packed 2246 r2246Den 0 1536 1172 96 320 r2246S0N1536 r2246S1536N1172
theorem r2246 : (∑ j : Row, |coeff 2246 j|) ≤ 8/10^11 :=
  close_row 2246 (p:=r2246Packed) (d:=r2246Den) (b:=416) r2246Bits r2246Scale (by decide) r2246S0N2708
#print axioms r2246
end HopfSpec.MixedReport.FrozenRows.RowBatch
