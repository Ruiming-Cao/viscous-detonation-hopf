import Round2uBatch1090P0
import Round2uBatch1090P1
import Round2uBatch1090P2
import Round2uBatch1090P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1090S0N1536 : Budget r1090Packed 1090 r1090Den 0 1536 1407 := @join r1090Packed 1090 r1090Den 0 768 768 48 1359 r1090Part0 r1090Part1
private theorem r1090S1536N1172 : Budget r1090Packed 1090 r1090Den 1536 1172 2384 := @join r1090Packed 1090 r1090Den 1536 768 404 2359 25 r1090Part2 r1090Part3
private theorem r1090S0N2708 : Budget r1090Packed 1090 r1090Den 0 2708 3791 := @join r1090Packed 1090 r1090Den 0 1536 1172 1407 2384 r1090S0N1536 r1090S1536N1172
theorem r1090 : (∑ j : Row, |coeff 1090 j|) ≤ 8/10^11 :=
  close_row 1090 (p:=r1090Packed) (d:=r1090Den) (b:=3791) r1090Bits r1090Scale (by decide) r1090S0N2708
#print axioms r1090
end HopfSpec.MixedReport.FrozenRows.RowBatch
