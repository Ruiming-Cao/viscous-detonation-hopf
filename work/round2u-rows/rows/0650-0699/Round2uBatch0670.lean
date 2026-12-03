import Round2uBatch0670P0
import Round2uBatch0670P1
import Round2uBatch0670P2
import Round2uBatch0670P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0670S0N1536 : Budget r0670Packed 670 r0670Den 0 1536 2623 := @join r0670Packed 670 r0670Den 0 768 768 348 2275 r0670Part0 r0670Part1
private theorem r0670S1536N1172 : Budget r0670Packed 670 r0670Den 1536 1172 2220 := @join r0670Packed 670 r0670Den 1536 768 404 2193 27 r0670Part2 r0670Part3
private theorem r0670S0N2708 : Budget r0670Packed 670 r0670Den 0 2708 4843 := @join r0670Packed 670 r0670Den 0 1536 1172 2623 2220 r0670S0N1536 r0670S1536N1172
theorem r0670 : (∑ j : Row, |coeff 670 j|) ≤ 8/10^11 :=
  close_row 670 (p:=r0670Packed) (d:=r0670Den) (b:=4843) r0670Bits r0670Scale (by decide) r0670S0N2708
#print axioms r0670
end HopfSpec.MixedReport.FrozenRows.RowBatch
