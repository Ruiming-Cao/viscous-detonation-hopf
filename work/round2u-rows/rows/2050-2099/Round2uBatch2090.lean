import Round2uBatch2090P0
import Round2uBatch2090P1
import Round2uBatch2090P2
import Round2uBatch2090P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2090S0N1536 : Budget r2090Packed 2090 r2090Den 0 1536 96 := @join r2090Packed 2090 r2090Den 0 768 768 48 48 r2090Part0 r2090Part1
private theorem r2090S1536N1172 : Budget r2090Packed 2090 r2090Den 1536 1172 521 := @join r2090Packed 2090 r2090Den 1536 768 404 496 25 r2090Part2 r2090Part3
private theorem r2090S0N2708 : Budget r2090Packed 2090 r2090Den 0 2708 617 := @join r2090Packed 2090 r2090Den 0 1536 1172 96 521 r2090S0N1536 r2090S1536N1172
theorem r2090 : (∑ j : Row, |coeff 2090 j|) ≤ 8/10^11 :=
  close_row 2090 (p:=r2090Packed) (d:=r2090Den) (b:=617) r2090Bits r2090Scale (by decide) r2090S0N2708
#print axioms r2090
end HopfSpec.MixedReport.FrozenRows.RowBatch
