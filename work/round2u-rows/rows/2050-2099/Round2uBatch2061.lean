import Round2uBatch2061P0
import Round2uBatch2061P1
import Round2uBatch2061P2
import Round2uBatch2061P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2061S0N1536 : Budget r2061Packed 2061 r2061Den 0 1536 96 := @join r2061Packed 2061 r2061Den 0 768 768 48 48 r2061Part0 r2061Part1
private theorem r2061S1536N1172 : Budget r2061Packed 2061 r2061Den 1536 1172 394 := @join r2061Packed 2061 r2061Den 1536 768 404 369 25 r2061Part2 r2061Part3
private theorem r2061S0N2708 : Budget r2061Packed 2061 r2061Den 0 2708 490 := @join r2061Packed 2061 r2061Den 0 1536 1172 96 394 r2061S0N1536 r2061S1536N1172
theorem r2061 : (∑ j : Row, |coeff 2061 j|) ≤ 8/10^11 :=
  close_row 2061 (p:=r2061Packed) (d:=r2061Den) (b:=490) r2061Bits r2061Scale (by decide) r2061S0N2708
#print axioms r2061
end HopfSpec.MixedReport.FrozenRows.RowBatch
