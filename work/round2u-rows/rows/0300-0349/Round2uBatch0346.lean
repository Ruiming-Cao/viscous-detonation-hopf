import Round2uBatch0346P0
import Round2uBatch0346P1
import Round2uBatch0346P2
import Round2uBatch0346P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0346S0N1536 : Budget r0346Packed 346 r0346Den 0 1536 3646 := @join r0346Packed 346 r0346Den 0 768 768 1293 2353 r0346Part0 r0346Part1
private theorem r0346S1536N1172 : Budget r0346Packed 346 r0346Den 1536 1172 2243 := @join r0346Packed 346 r0346Den 1536 768 404 2216 27 r0346Part2 r0346Part3
private theorem r0346S0N2708 : Budget r0346Packed 346 r0346Den 0 2708 5889 := @join r0346Packed 346 r0346Den 0 1536 1172 3646 2243 r0346S0N1536 r0346S1536N1172
theorem r0346 : (∑ j : Row, |coeff 346 j|) ≤ 8/10^11 :=
  close_row 346 (p:=r0346Packed) (d:=r0346Den) (b:=5889) r0346Bits r0346Scale (by decide) r0346S0N2708
#print axioms r0346
end HopfSpec.MixedReport.FrozenRows.RowBatch
