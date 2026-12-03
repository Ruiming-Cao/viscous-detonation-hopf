import Round2uBatch0300P0
import Round2uBatch0300P1
import Round2uBatch0300P2
import Round2uBatch0300P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0300S0N1536 : Budget r0300Packed 300 r0300Den 0 1536 927 := @join r0300Packed 300 r0300Den 0 768 768 357 570 r0300Part0 r0300Part1
private theorem r0300S1536N1172 : Budget r0300Packed 300 r0300Den 1536 1172 604 := @join r0300Packed 300 r0300Den 1536 768 404 579 25 r0300Part2 r0300Part3
private theorem r0300S0N2708 : Budget r0300Packed 300 r0300Den 0 2708 1531 := @join r0300Packed 300 r0300Den 0 1536 1172 927 604 r0300S0N1536 r0300S1536N1172
theorem r0300 : (∑ j : Row, |coeff 300 j|) ≤ 8/10^11 :=
  close_row 300 (p:=r0300Packed) (d:=r0300Den) (b:=1531) r0300Bits r0300Scale (by decide) r0300S0N2708
#print axioms r0300
end HopfSpec.MixedReport.FrozenRows.RowBatch
