import Round2uBatch1230P0
import Round2uBatch1230P1
import Round2uBatch1230P2
import Round2uBatch1230P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1230S0N1536 : Budget r1230Packed 1230 r1230Den 0 1536 1169 := @join r1230Packed 1230 r1230Den 0 768 768 48 1121 r1230Part0 r1230Part1
private theorem r1230S1536N1172 : Budget r1230Packed 1230 r1230Den 1536 1172 2290 := @join r1230Packed 1230 r1230Den 1536 768 404 2265 25 r1230Part2 r1230Part3
private theorem r1230S0N2708 : Budget r1230Packed 1230 r1230Den 0 2708 3459 := @join r1230Packed 1230 r1230Den 0 1536 1172 1169 2290 r1230S0N1536 r1230S1536N1172
theorem r1230 : (∑ j : Row, |coeff 1230 j|) ≤ 8/10^11 :=
  close_row 1230 (p:=r1230Packed) (d:=r1230Den) (b:=3459) r1230Bits r1230Scale (by decide) r1230S0N2708
#print axioms r1230
end HopfSpec.MixedReport.FrozenRows.RowBatch
