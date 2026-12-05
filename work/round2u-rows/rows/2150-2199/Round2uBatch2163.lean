import Round2uBatch2163P0
import Round2uBatch2163P1
import Round2uBatch2163P2
import Round2uBatch2163P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2163S0N1536 : Budget r2163Packed 2163 r2163Den 0 1536 96 := @join r2163Packed 2163 r2163Den 0 768 768 48 48 r2163Part0 r2163Part1
private theorem r2163S1536N1172 : Budget r2163Packed 2163 r2163Den 1536 1172 136 := @join r2163Packed 2163 r2163Den 1536 768 404 111 25 r2163Part2 r2163Part3
private theorem r2163S0N2708 : Budget r2163Packed 2163 r2163Den 0 2708 232 := @join r2163Packed 2163 r2163Den 0 1536 1172 96 136 r2163S0N1536 r2163S1536N1172
theorem r2163 : (∑ j : Row, |coeff 2163 j|) ≤ 8/10^11 :=
  close_row 2163 (p:=r2163Packed) (d:=r2163Den) (b:=232) r2163Bits r2163Scale (by decide) r2163S0N2708
#print axioms r2163
end HopfSpec.MixedReport.FrozenRows.RowBatch
