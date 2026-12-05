import Round2uBatch2023P0
import Round2uBatch2023P1
import Round2uBatch2023P2
import Round2uBatch2023P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2023S0N1536 : Budget r2023Packed 2023 r2023Den 0 1536 96 := @join r2023Packed 2023 r2023Den 0 768 768 48 48 r2023Part0 r2023Part1
private theorem r2023S1536N1172 : Budget r2023Packed 2023 r2023Den 1536 1172 316 := @join r2023Packed 2023 r2023Den 1536 768 404 291 25 r2023Part2 r2023Part3
private theorem r2023S0N2708 : Budget r2023Packed 2023 r2023Den 0 2708 412 := @join r2023Packed 2023 r2023Den 0 1536 1172 96 316 r2023S0N1536 r2023S1536N1172
theorem r2023 : (∑ j : Row, |coeff 2023 j|) ≤ 8/10^11 :=
  close_row 2023 (p:=r2023Packed) (d:=r2023Den) (b:=412) r2023Bits r2023Scale (by decide) r2023S0N2708
#print axioms r2023
end HopfSpec.MixedReport.FrozenRows.RowBatch
