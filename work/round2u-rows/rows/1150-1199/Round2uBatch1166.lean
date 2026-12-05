import Round2uBatch1166P0
import Round2uBatch1166P1
import Round2uBatch1166P2
import Round2uBatch1166P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1166S0N1536 : Budget r1166Packed 1166 r1166Den 0 1536 1312 := @join r1166Packed 1166 r1166Den 0 768 768 48 1264 r1166Part0 r1166Part1
private theorem r1166S1536N1172 : Budget r1166Packed 1166 r1166Den 1536 1172 2276 := @join r1166Packed 1166 r1166Den 1536 768 404 2250 26 r1166Part2 r1166Part3
private theorem r1166S0N2708 : Budget r1166Packed 1166 r1166Den 0 2708 3588 := @join r1166Packed 1166 r1166Den 0 1536 1172 1312 2276 r1166S0N1536 r1166S1536N1172
theorem r1166 : (∑ j : Row, |coeff 1166 j|) ≤ 8/10^11 :=
  close_row 1166 (p:=r1166Packed) (d:=r1166Den) (b:=3588) r1166Bits r1166Scale (by decide) r1166S0N2708
#print axioms r1166
end HopfSpec.MixedReport.FrozenRows.RowBatch
