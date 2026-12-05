import Round2uBatch1199P0
import Round2uBatch1199P1
import Round2uBatch1199P2
import Round2uBatch1199P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1199S0N1536 : Budget r1199Packed 1199 r1199Den 0 1536 499 := @join r1199Packed 1199 r1199Den 0 768 768 48 451 r1199Part0 r1199Part1
private theorem r1199S1536N1172 : Budget r1199Packed 1199 r1199Den 1536 1172 763 := @join r1199Packed 1199 r1199Den 1536 768 404 738 25 r1199Part2 r1199Part3
private theorem r1199S0N2708 : Budget r1199Packed 1199 r1199Den 0 2708 1262 := @join r1199Packed 1199 r1199Den 0 1536 1172 499 763 r1199S0N1536 r1199S1536N1172
theorem r1199 : (∑ j : Row, |coeff 1199 j|) ≤ 8/10^11 :=
  close_row 1199 (p:=r1199Packed) (d:=r1199Den) (b:=1262) r1199Bits r1199Scale (by decide) r1199S0N2708
#print axioms r1199
end HopfSpec.MixedReport.FrozenRows.RowBatch
