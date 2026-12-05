import Round2uBatch2042P0
import Round2uBatch2042P1
import Round2uBatch2042P2
import Round2uBatch2042P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2042S0N1536 : Budget r2042Packed 2042 r2042Den 0 1536 96 := @join r2042Packed 2042 r2042Den 0 768 768 48 48 r2042Part0 r2042Part1
private theorem r2042S1536N1172 : Budget r2042Packed 2042 r2042Den 1536 1172 479 := @join r2042Packed 2042 r2042Den 1536 768 404 453 26 r2042Part2 r2042Part3
private theorem r2042S0N2708 : Budget r2042Packed 2042 r2042Den 0 2708 575 := @join r2042Packed 2042 r2042Den 0 1536 1172 96 479 r2042S0N1536 r2042S1536N1172
theorem r2042 : (∑ j : Row, |coeff 2042 j|) ≤ 8/10^11 :=
  close_row 2042 (p:=r2042Packed) (d:=r2042Den) (b:=575) r2042Bits r2042Scale (by decide) r2042S0N2708
#print axioms r2042
end HopfSpec.MixedReport.FrozenRows.RowBatch
