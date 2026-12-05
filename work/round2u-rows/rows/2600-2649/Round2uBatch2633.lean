import Round2uBatch2633P0
import Round2uBatch2633P1
import Round2uBatch2633P2
import Round2uBatch2633P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2633S0N1536 : Budget r2633Packed 2633 r2633Den 0 1536 96 := @join r2633Packed 2633 r2633Den 0 768 768 48 48 r2633Part0 r2633Part1
private theorem r2633S1536N1172 : Budget r2633Packed 2633 r2633Den 1536 1172 1313 := @join r2633Packed 2633 r2633Den 1536 768 404 48 1265 r2633Part2 r2633Part3
private theorem r2633S0N2708 : Budget r2633Packed 2633 r2633Den 0 2708 1409 := @join r2633Packed 2633 r2633Den 0 1536 1172 96 1313 r2633S0N1536 r2633S1536N1172
theorem r2633 : (∑ j : Row, |coeff 2633 j|) ≤ 8/10^11 :=
  close_row 2633 (p:=r2633Packed) (d:=r2633Den) (b:=1409) r2633Bits r2633Scale (by decide) r2633S0N2708
#print axioms r2633
end HopfSpec.MixedReport.FrozenRows.RowBatch
