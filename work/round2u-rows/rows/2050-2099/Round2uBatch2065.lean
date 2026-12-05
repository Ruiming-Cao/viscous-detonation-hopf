import Round2uBatch2065P0
import Round2uBatch2065P1
import Round2uBatch2065P2
import Round2uBatch2065P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2065S0N1536 : Budget r2065Packed 2065 r2065Den 0 1536 96 := @join r2065Packed 2065 r2065Den 0 768 768 48 48 r2065Part0 r2065Part1
private theorem r2065S1536N1172 : Budget r2065Packed 2065 r2065Den 1536 1172 369 := @join r2065Packed 2065 r2065Den 1536 768 404 344 25 r2065Part2 r2065Part3
private theorem r2065S0N2708 : Budget r2065Packed 2065 r2065Den 0 2708 465 := @join r2065Packed 2065 r2065Den 0 1536 1172 96 369 r2065S0N1536 r2065S1536N1172
theorem r2065 : (∑ j : Row, |coeff 2065 j|) ≤ 8/10^11 :=
  close_row 2065 (p:=r2065Packed) (d:=r2065Den) (b:=465) r2065Bits r2065Scale (by decide) r2065S0N2708
#print axioms r2065
end HopfSpec.MixedReport.FrozenRows.RowBatch
