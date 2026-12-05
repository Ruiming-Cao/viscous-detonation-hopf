import Round2uBatch1430P0
import Round2uBatch1430P1
import Round2uBatch1430P2
import Round2uBatch1430P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1430S0N1536 : Budget r1430Packed 1430 r1430Den 0 1536 461 := @join r1430Packed 1430 r1430Den 0 768 768 48 413 r1430Part0 r1430Part1
private theorem r1430S1536N1172 : Budget r1430Packed 1430 r1430Den 1536 1172 2239 := @join r1430Packed 1430 r1430Den 1536 768 404 2214 25 r1430Part2 r1430Part3
private theorem r1430S0N2708 : Budget r1430Packed 1430 r1430Den 0 2708 2700 := @join r1430Packed 1430 r1430Den 0 1536 1172 461 2239 r1430S0N1536 r1430S1536N1172
theorem r1430 : (∑ j : Row, |coeff 1430 j|) ≤ 8/10^11 :=
  close_row 1430 (p:=r1430Packed) (d:=r1430Den) (b:=2700) r1430Bits r1430Scale (by decide) r1430S0N2708
#print axioms r1430
end HopfSpec.MixedReport.FrozenRows.RowBatch
