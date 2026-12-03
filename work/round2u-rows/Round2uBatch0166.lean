import Round2uBatch0166P0
import Round2uBatch0166P1
import Round2uBatch0166P2
import Round2uBatch0166P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0166S0N1536 : Budget r0166Packed 166 r0166Den 0 1536 4113 := @join r0166Packed 166 r0166Den 0 768 768 1863 2250 r0166Part0 r0166Part1
private theorem r0166S1536N1172 : Budget r0166Packed 166 r0166Den 1536 1172 2280 := @join r0166Packed 166 r0166Den 1536 768 404 2254 26 r0166Part2 r0166Part3
private theorem r0166S0N2708 : Budget r0166Packed 166 r0166Den 0 2708 6393 := @join r0166Packed 166 r0166Den 0 1536 1172 4113 2280 r0166S0N1536 r0166S1536N1172
theorem r0166 : (∑ j : Row, |coeff 166 j|) ≤ 8/10^11 :=
  close_row 166 (p:=r0166Packed) (d:=r0166Den) (b:=6393) r0166Bits r0166Scale (by decide) r0166S0N2708
#print axioms r0166
end HopfSpec.MixedReport.FrozenRows.RowBatch
