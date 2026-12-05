import Round2uBatch0946P0
import Round2uBatch0946P1
import Round2uBatch0946P2
import Round2uBatch0946P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0946S0N1536 : Budget r0946Packed 946 r0946Den 0 1536 1925 := @join r0946Packed 946 r0946Den 0 768 768 48 1877 r0946Part0 r0946Part1
private theorem r0946S1536N1172 : Budget r0946Packed 946 r0946Den 1536 1172 2195 := @join r0946Packed 946 r0946Den 1536 768 404 2170 25 r0946Part2 r0946Part3
private theorem r0946S0N2708 : Budget r0946Packed 946 r0946Den 0 2708 4120 := @join r0946Packed 946 r0946Den 0 1536 1172 1925 2195 r0946S0N1536 r0946S1536N1172
theorem r0946 : (∑ j : Row, |coeff 946 j|) ≤ 8/10^11 :=
  close_row 946 (p:=r0946Packed) (d:=r0946Den) (b:=4120) r0946Bits r0946Scale (by decide) r0946S0N2708
#print axioms r0946
end HopfSpec.MixedReport.FrozenRows.RowBatch
