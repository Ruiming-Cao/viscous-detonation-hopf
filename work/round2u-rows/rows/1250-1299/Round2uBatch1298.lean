import Round2uBatch1298P0
import Round2uBatch1298P1
import Round2uBatch1298P2
import Round2uBatch1298P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1298S0N1536 : Budget r1298Packed 1298 r1298Den 0 1536 833 := @join r1298Packed 1298 r1298Den 0 768 768 48 785 r1298Part0 r1298Part1
private theorem r1298S1536N1172 : Budget r1298Packed 1298 r1298Den 1536 1172 2307 := @join r1298Packed 1298 r1298Den 1536 768 404 2282 25 r1298Part2 r1298Part3
private theorem r1298S0N2708 : Budget r1298Packed 1298 r1298Den 0 2708 3140 := @join r1298Packed 1298 r1298Den 0 1536 1172 833 2307 r1298S0N1536 r1298S1536N1172
theorem r1298 : (∑ j : Row, |coeff 1298 j|) ≤ 8/10^11 :=
  close_row 1298 (p:=r1298Packed) (d:=r1298Den) (b:=3140) r1298Bits r1298Scale (by decide) r1298S0N2708
#print axioms r1298
end HopfSpec.MixedReport.FrozenRows.RowBatch
