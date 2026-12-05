import Round2uBatch2270P0
import Round2uBatch2270P1
import Round2uBatch2270P2
import Round2uBatch2270P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2270S0N1536 : Budget r2270Packed 2270 r2270Den 0 1536 96 := @join r2270Packed 2270 r2270Den 0 768 768 48 48 r2270Part0 r2270Part1
private theorem r2270S1536N1172 : Budget r2270Packed 2270 r2270Den 1536 1172 261 := @join r2270Packed 2270 r2270Den 1536 768 404 134 127 r2270Part2 r2270Part3
private theorem r2270S0N2708 : Budget r2270Packed 2270 r2270Den 0 2708 357 := @join r2270Packed 2270 r2270Den 0 1536 1172 96 261 r2270S0N1536 r2270S1536N1172
theorem r2270 : (∑ j : Row, |coeff 2270 j|) ≤ 8/10^11 :=
  close_row 2270 (p:=r2270Packed) (d:=r2270Den) (b:=357) r2270Bits r2270Scale (by decide) r2270S0N2708
#print axioms r2270
end HopfSpec.MixedReport.FrozenRows.RowBatch
