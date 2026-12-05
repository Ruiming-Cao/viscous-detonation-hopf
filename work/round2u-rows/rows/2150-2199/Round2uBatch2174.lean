import Round2uBatch2174P0
import Round2uBatch2174P1
import Round2uBatch2174P2
import Round2uBatch2174P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2174S0N1536 : Budget r2174Packed 2174 r2174Den 0 1536 96 := @join r2174Packed 2174 r2174Den 0 768 768 48 48 r2174Part0 r2174Part1
private theorem r2174S1536N1172 : Budget r2174Packed 2174 r2174Den 1536 1172 227 := @join r2174Packed 2174 r2174Den 1536 768 404 199 28 r2174Part2 r2174Part3
private theorem r2174S0N2708 : Budget r2174Packed 2174 r2174Den 0 2708 323 := @join r2174Packed 2174 r2174Den 0 1536 1172 96 227 r2174S0N1536 r2174S1536N1172
theorem r2174 : (∑ j : Row, |coeff 2174 j|) ≤ 8/10^11 :=
  close_row 2174 (p:=r2174Packed) (d:=r2174Den) (b:=323) r2174Bits r2174Scale (by decide) r2174S0N2708
#print axioms r2174
end HopfSpec.MixedReport.FrozenRows.RowBatch
