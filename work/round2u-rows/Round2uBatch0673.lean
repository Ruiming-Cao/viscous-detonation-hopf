import Round2uBatch0673P0
import Round2uBatch0673P1
import Round2uBatch0673P2
import Round2uBatch0673P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0673S0N1536 : Budget r0673Packed 673 r0673Den 0 1536 1625 := @join r0673Packed 673 r0673Den 0 768 768 224 1401 r0673Part0 r0673Part1
private theorem r0673S1536N1172 : Budget r0673Packed 673 r0673Den 1536 1172 1377 := @join r0673Packed 673 r0673Den 1536 768 404 1352 25 r0673Part2 r0673Part3
private theorem r0673S0N2708 : Budget r0673Packed 673 r0673Den 0 2708 3002 := @join r0673Packed 673 r0673Den 0 1536 1172 1625 1377 r0673S0N1536 r0673S1536N1172
theorem r0673 : (∑ j : Row, |coeff 673 j|) ≤ 8/10^11 :=
  close_row 673 (p:=r0673Packed) (d:=r0673Den) (b:=3002) r0673Bits r0673Scale (by decide) r0673S0N2708
#print axioms r0673
end HopfSpec.MixedReport.FrozenRows.RowBatch
