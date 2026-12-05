import Round2uBatch2649P0
import Round2uBatch2649P1
import Round2uBatch2649P2
import Round2uBatch2649P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2649S0N1536 : Budget r2649Packed 2649 r2649Den 0 1536 96 := @join r2649Packed 2649 r2649Den 0 768 768 48 48 r2649Part0 r2649Part1
private theorem r2649S1536N1172 : Budget r2649Packed 2649 r2649Den 1536 1172 1369 := @join r2649Packed 2649 r2649Den 1536 768 404 48 1321 r2649Part2 r2649Part3
private theorem r2649S0N2708 : Budget r2649Packed 2649 r2649Den 0 2708 1465 := @join r2649Packed 2649 r2649Den 0 1536 1172 96 1369 r2649S0N1536 r2649S1536N1172
theorem r2649 : (∑ j : Row, |coeff 2649 j|) ≤ 8/10^11 :=
  close_row 2649 (p:=r2649Packed) (d:=r2649Den) (b:=1465) r2649Bits r2649Scale (by decide) r2649S0N2708
#print axioms r2649
end HopfSpec.MixedReport.FrozenRows.RowBatch
