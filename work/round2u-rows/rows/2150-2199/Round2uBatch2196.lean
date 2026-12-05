import Round2uBatch2196P0
import Round2uBatch2196P1
import Round2uBatch2196P2
import Round2uBatch2196P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2196S0N1536 : Budget r2196Packed 2196 r2196Den 0 1536 96 := @join r2196Packed 2196 r2196Den 0 768 768 48 48 r2196Part0 r2196Part1
private theorem r2196S1536N1172 : Budget r2196Packed 2196 r2196Den 1536 1172 103 := @join r2196Packed 2196 r2196Den 1536 768 404 78 25 r2196Part2 r2196Part3
private theorem r2196S0N2708 : Budget r2196Packed 2196 r2196Den 0 2708 199 := @join r2196Packed 2196 r2196Den 0 1536 1172 96 103 r2196S0N1536 r2196S1536N1172
theorem r2196 : (∑ j : Row, |coeff 2196 j|) ≤ 8/10^11 :=
  close_row 2196 (p:=r2196Packed) (d:=r2196Den) (b:=199) r2196Bits r2196Scale (by decide) r2196S0N2708
#print axioms r2196
end HopfSpec.MixedReport.FrozenRows.RowBatch
