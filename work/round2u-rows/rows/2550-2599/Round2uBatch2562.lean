import Round2uBatch2562P0
import Round2uBatch2562P1
import Round2uBatch2562P2
import Round2uBatch2562P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2562S0N1536 : Budget r2562Packed 2562 r2562Den 0 1536 96 := @join r2562Packed 2562 r2562Den 0 768 768 48 48 r2562Part0 r2562Part1
private theorem r2562S1536N1172 : Budget r2562Packed 2562 r2562Den 1536 1172 4769 := @join r2562Packed 2562 r2562Den 1536 768 404 48 4721 r2562Part2 r2562Part3
private theorem r2562S0N2708 : Budget r2562Packed 2562 r2562Den 0 2708 4865 := @join r2562Packed 2562 r2562Den 0 1536 1172 96 4769 r2562S0N1536 r2562S1536N1172
theorem r2562 : (∑ j : Row, |coeff 2562 j|) ≤ 8/10^11 :=
  close_row 2562 (p:=r2562Packed) (d:=r2562Den) (b:=4865) r2562Bits r2562Scale (by decide) r2562S0N2708
#print axioms r2562
end HopfSpec.MixedReport.FrozenRows.RowBatch
