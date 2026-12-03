import Round2uBatch0422P0
import Round2uBatch0422P1
import Round2uBatch0422P2
import Round2uBatch0422P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0422S0N1536 : Budget r0422Packed 422 r0422Den 0 1536 3489 := @join r0422Packed 422 r0422Den 0 768 768 1084 2405 r0422Part0 r0422Part1
private theorem r0422S1536N1172 : Budget r0422Packed 422 r0422Den 1536 1172 2304 := @join r0422Packed 422 r0422Den 1536 768 404 2279 25 r0422Part2 r0422Part3
private theorem r0422S0N2708 : Budget r0422Packed 422 r0422Den 0 2708 5793 := @join r0422Packed 422 r0422Den 0 1536 1172 3489 2304 r0422S0N1536 r0422S1536N1172
theorem r0422 : (∑ j : Row, |coeff 422 j|) ≤ 8/10^11 :=
  close_row 422 (p:=r0422Packed) (d:=r0422Den) (b:=5793) r0422Bits r0422Scale (by decide) r0422S0N2708
#print axioms r0422
end HopfSpec.MixedReport.FrozenRows.RowBatch
