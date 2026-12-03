import Round2uBatch0182P0
import Round2uBatch0182P1
import Round2uBatch0182P2
import Round2uBatch0182P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0182S0N1536 : Budget r0182Packed 182 r0182Den 0 1536 3966 := @join r0182Packed 182 r0182Den 0 768 768 1814 2152 r0182Part0 r0182Part1
private theorem r0182S1536N1172 : Budget r0182Packed 182 r0182Den 1536 1172 2425 := @join r0182Packed 182 r0182Den 1536 768 404 2400 25 r0182Part2 r0182Part3
private theorem r0182S0N2708 : Budget r0182Packed 182 r0182Den 0 2708 6391 := @join r0182Packed 182 r0182Den 0 1536 1172 3966 2425 r0182S0N1536 r0182S1536N1172
theorem r0182 : (∑ j : Row, |coeff 182 j|) ≤ 8/10^11 :=
  close_row 182 (p:=r0182Packed) (d:=r0182Den) (b:=6391) r0182Bits r0182Scale (by decide) r0182S0N2708
#print axioms r0182
end HopfSpec.MixedReport.FrozenRows.RowBatch
