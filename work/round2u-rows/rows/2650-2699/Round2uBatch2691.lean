import Round2uBatch2691P0
import Round2uBatch2691P1
import Round2uBatch2691P2
import Round2uBatch2691P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2691S0N1536 : Budget r2691Packed 2691 r2691Den 0 1536 96 := @join r2691Packed 2691 r2691Den 0 768 768 48 48 r2691Part0 r2691Part1
private theorem r2691S1536N1172 : Budget r2691Packed 2691 r2691Den 1536 1172 556 := @join r2691Packed 2691 r2691Den 1536 768 404 48 508 r2691Part2 r2691Part3
private theorem r2691S0N2708 : Budget r2691Packed 2691 r2691Den 0 2708 652 := @join r2691Packed 2691 r2691Den 0 1536 1172 96 556 r2691S0N1536 r2691S1536N1172
theorem r2691 : (∑ j : Row, |coeff 2691 j|) ≤ 8/10^11 :=
  close_row 2691 (p:=r2691Packed) (d:=r2691Den) (b:=652) r2691Bits r2691Scale (by decide) r2691S0N2708
#print axioms r2691
end HopfSpec.MixedReport.FrozenRows.RowBatch
