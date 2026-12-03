import Round2uBatch0419P0
import Round2uBatch0419P1
import Round2uBatch0419P2
import Round2uBatch0419P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0419S0N1536 : Budget r0419Packed 419 r0419Den 0 1536 1189 := @join r0419Packed 419 r0419Den 0 768 768 406 783 r0419Part0 r0419Part1
private theorem r0419S1536N1172 : Budget r0419Packed 419 r0419Den 1536 1172 760 := @join r0419Packed 419 r0419Den 1536 768 404 735 25 r0419Part2 r0419Part3
private theorem r0419S0N2708 : Budget r0419Packed 419 r0419Den 0 2708 1949 := @join r0419Packed 419 r0419Den 0 1536 1172 1189 760 r0419S0N1536 r0419S1536N1172
theorem r0419 : (∑ j : Row, |coeff 419 j|) ≤ 8/10^11 :=
  close_row 419 (p:=r0419Packed) (d:=r0419Den) (b:=1949) r0419Bits r0419Scale (by decide) r0419S0N2708
#print axioms r0419
end HopfSpec.MixedReport.FrozenRows.RowBatch
