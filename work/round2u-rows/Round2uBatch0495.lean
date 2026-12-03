import Round2uBatch0495P0
import Round2uBatch0495P1
import Round2uBatch0495P2
import Round2uBatch0495P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0495S0N1536 : Budget r0495Packed 495 r0495Den 0 1536 1129 := @join r0495Packed 495 r0495Den 0 768 768 332 797 r0495Part0 r0495Part1
private theorem r0495S1536N1172 : Budget r0495Packed 495 r0495Den 1536 1172 778 := @join r0495Packed 495 r0495Den 1536 768 404 753 25 r0495Part2 r0495Part3
private theorem r0495S0N2708 : Budget r0495Packed 495 r0495Den 0 2708 1907 := @join r0495Packed 495 r0495Den 0 1536 1172 1129 778 r0495S0N1536 r0495S1536N1172
theorem r0495 : (∑ j : Row, |coeff 495 j|) ≤ 8/10^11 :=
  close_row 495 (p:=r0495Packed) (d:=r0495Den) (b:=1907) r0495Bits r0495Scale (by decide) r0495S0N2708
#print axioms r0495
end HopfSpec.MixedReport.FrozenRows.RowBatch
