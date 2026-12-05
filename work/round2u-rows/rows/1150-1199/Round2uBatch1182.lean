import Round2uBatch1182P0
import Round2uBatch1182P1
import Round2uBatch1182P2
import Round2uBatch1182P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1182S0N1536 : Budget r1182Packed 1182 r1182Den 0 1536 1383 := @join r1182Packed 1182 r1182Den 0 768 768 48 1335 r1182Part0 r1182Part1
private theorem r1182S1536N1172 : Budget r1182Packed 1182 r1182Den 1536 1172 2359 := @join r1182Packed 1182 r1182Den 1536 768 404 2333 26 r1182Part2 r1182Part3
private theorem r1182S0N2708 : Budget r1182Packed 1182 r1182Den 0 2708 3742 := @join r1182Packed 1182 r1182Den 0 1536 1172 1383 2359 r1182S0N1536 r1182S1536N1172
theorem r1182 : (∑ j : Row, |coeff 1182 j|) ≤ 8/10^11 :=
  close_row 1182 (p:=r1182Packed) (d:=r1182Den) (b:=3742) r1182Bits r1182Scale (by decide) r1182S0N2708
#print axioms r1182
end HopfSpec.MixedReport.FrozenRows.RowBatch
