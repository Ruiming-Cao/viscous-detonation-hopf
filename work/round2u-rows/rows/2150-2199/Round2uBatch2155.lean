import Round2uBatch2155P0
import Round2uBatch2155P1
import Round2uBatch2155P2
import Round2uBatch2155P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2155S0N1536 : Budget r2155Packed 2155 r2155Den 0 1536 96 := @join r2155Packed 2155 r2155Den 0 768 768 48 48 r2155Part0 r2155Part1
private theorem r2155S1536N1172 : Budget r2155Packed 2155 r2155Den 1536 1172 163 := @join r2155Packed 2155 r2155Den 1536 768 404 138 25 r2155Part2 r2155Part3
private theorem r2155S0N2708 : Budget r2155Packed 2155 r2155Den 0 2708 259 := @join r2155Packed 2155 r2155Den 0 1536 1172 96 163 r2155S0N1536 r2155S1536N1172
theorem r2155 : (∑ j : Row, |coeff 2155 j|) ≤ 8/10^11 :=
  close_row 2155 (p:=r2155Packed) (d:=r2155Den) (b:=259) r2155Bits r2155Scale (by decide) r2155S0N2708
#print axioms r2155
end HopfSpec.MixedReport.FrozenRows.RowBatch
