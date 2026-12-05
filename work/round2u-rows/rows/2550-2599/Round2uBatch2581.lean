import Round2uBatch2581P0
import Round2uBatch2581P1
import Round2uBatch2581P2
import Round2uBatch2581P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2581S0N1536 : Budget r2581Packed 2581 r2581Den 0 1536 96 := @join r2581Packed 2581 r2581Den 0 768 768 48 48 r2581Part0 r2581Part1
private theorem r2581S1536N1172 : Budget r2581Packed 2581 r2581Den 1536 1172 1947 := @join r2581Packed 2581 r2581Den 1536 768 404 48 1899 r2581Part2 r2581Part3
private theorem r2581S0N2708 : Budget r2581Packed 2581 r2581Den 0 2708 2043 := @join r2581Packed 2581 r2581Den 0 1536 1172 96 1947 r2581S0N1536 r2581S1536N1172
theorem r2581 : (∑ j : Row, |coeff 2581 j|) ≤ 8/10^11 :=
  close_row 2581 (p:=r2581Packed) (d:=r2581Den) (b:=2043) r2581Bits r2581Scale (by decide) r2581S0N2708
#print axioms r2581
end HopfSpec.MixedReport.FrozenRows.RowBatch
