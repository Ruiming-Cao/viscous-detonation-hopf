import Round2uBatch2138P0
import Round2uBatch2138P1
import Round2uBatch2138P2
import Round2uBatch2138P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2138S0N1536 : Budget r2138Packed 2138 r2138Den 0 1536 96 := @join r2138Packed 2138 r2138Den 0 768 768 48 48 r2138Part0 r2138Part1
private theorem r2138S1536N1172 : Budget r2138Packed 2138 r2138Den 1536 1172 289 := @join r2138Packed 2138 r2138Den 1536 768 404 264 25 r2138Part2 r2138Part3
private theorem r2138S0N2708 : Budget r2138Packed 2138 r2138Den 0 2708 385 := @join r2138Packed 2138 r2138Den 0 1536 1172 96 289 r2138S0N1536 r2138S1536N1172
theorem r2138 : (∑ j : Row, |coeff 2138 j|) ≤ 8/10^11 :=
  close_row 2138 (p:=r2138Packed) (d:=r2138Den) (b:=385) r2138Bits r2138Scale (by decide) r2138S0N2708
#print axioms r2138
end HopfSpec.MixedReport.FrozenRows.RowBatch
