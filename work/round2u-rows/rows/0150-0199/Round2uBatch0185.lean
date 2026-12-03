import Round2uBatch0185P0
import Round2uBatch0185P1
import Round2uBatch0185P2
import Round2uBatch0185P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0185S0N1536 : Budget r0185Packed 185 r0185Den 0 1536 2300 := @join r0185Packed 185 r0185Den 0 768 768 987 1313 r0185Part0 r0185Part1
private theorem r0185S1536N1172 : Budget r0185Packed 185 r0185Den 1536 1172 1394 := @join r0185Packed 185 r0185Den 1536 768 404 1369 25 r0185Part2 r0185Part3
private theorem r0185S0N2708 : Budget r0185Packed 185 r0185Den 0 2708 3694 := @join r0185Packed 185 r0185Den 0 1536 1172 2300 1394 r0185S0N1536 r0185S1536N1172
theorem r0185 : (∑ j : Row, |coeff 185 j|) ≤ 8/10^11 :=
  close_row 185 (p:=r0185Packed) (d:=r0185Den) (b:=3694) r0185Bits r0185Scale (by decide) r0185S0N2708
#print axioms r0185
end HopfSpec.MixedReport.FrozenRows.RowBatch
