import Round2uBatch1300P0
import Round2uBatch1300P1
import Round2uBatch1300P2
import Round2uBatch1300P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1300S0N1536 : Budget r1300Packed 1300 r1300Den 0 1536 282 := @join r1300Packed 1300 r1300Den 0 768 768 48 234 r1300Part0 r1300Part1
private theorem r1300S1536N1172 : Budget r1300Packed 1300 r1300Den 1536 1172 572 := @join r1300Packed 1300 r1300Den 1536 768 404 547 25 r1300Part2 r1300Part3
private theorem r1300S0N2708 : Budget r1300Packed 1300 r1300Den 0 2708 854 := @join r1300Packed 1300 r1300Den 0 1536 1172 282 572 r1300S0N1536 r1300S1536N1172
theorem r1300 : (∑ j : Row, |coeff 1300 j|) ≤ 8/10^11 :=
  close_row 1300 (p:=r1300Packed) (d:=r1300Den) (b:=854) r1300Bits r1300Scale (by decide) r1300S0N2708
#print axioms r1300
end HopfSpec.MixedReport.FrozenRows.RowBatch
