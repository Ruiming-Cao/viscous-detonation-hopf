import Round2uBatch2182P0
import Round2uBatch2182P1
import Round2uBatch2182P2
import Round2uBatch2182P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2182S0N1536 : Budget r2182Packed 2182 r2182Den 0 1536 96 := @join r2182Packed 2182 r2182Den 0 768 768 48 48 r2182Part0 r2182Part1
private theorem r2182S1536N1172 : Budget r2182Packed 2182 r2182Den 1536 1172 247 := @join r2182Packed 2182 r2182Den 1536 768 404 219 28 r2182Part2 r2182Part3
private theorem r2182S0N2708 : Budget r2182Packed 2182 r2182Den 0 2708 343 := @join r2182Packed 2182 r2182Den 0 1536 1172 96 247 r2182S0N1536 r2182S1536N1172
theorem r2182 : (∑ j : Row, |coeff 2182 j|) ≤ 8/10^11 :=
  close_row 2182 (p:=r2182Packed) (d:=r2182Den) (b:=343) r2182Bits r2182Scale (by decide) r2182S0N2708
#print axioms r2182
end HopfSpec.MixedReport.FrozenRows.RowBatch
