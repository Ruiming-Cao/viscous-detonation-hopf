import Round2uBatch1363P0
import Round2uBatch1363P1
import Round2uBatch1363P2
import Round2uBatch1363P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1363S0N1536 : Budget r1363Packed 1363 r1363Den 0 1536 313 := @join r1363Packed 1363 r1363Den 0 768 768 48 265 r1363Part0 r1363Part1
private theorem r1363S1536N1172 : Budget r1363Packed 1363 r1363Den 1536 1172 814 := @join r1363Packed 1363 r1363Den 1536 768 404 789 25 r1363Part2 r1363Part3
private theorem r1363S0N2708 : Budget r1363Packed 1363 r1363Den 0 2708 1127 := @join r1363Packed 1363 r1363Den 0 1536 1172 313 814 r1363S0N1536 r1363S1536N1172
theorem r1363 : (∑ j : Row, |coeff 1363 j|) ≤ 8/10^11 :=
  close_row 1363 (p:=r1363Packed) (d:=r1363Den) (b:=1127) r1363Bits r1363Scale (by decide) r1363S0N2708
#print axioms r1363
end HopfSpec.MixedReport.FrozenRows.RowBatch
