import Round2uBatch1151P0
import Round2uBatch1151P1
import Round2uBatch1151P2
import Round2uBatch1151P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1151S0N1536 : Budget r1151Packed 1151 r1151Den 0 1536 518 := @join r1151Packed 1151 r1151Den 0 768 768 48 470 r1151Part0 r1151Part1
private theorem r1151S1536N1172 : Budget r1151Packed 1151 r1151Den 1536 1172 805 := @join r1151Packed 1151 r1151Den 1536 768 404 780 25 r1151Part2 r1151Part3
private theorem r1151S0N2708 : Budget r1151Packed 1151 r1151Den 0 2708 1323 := @join r1151Packed 1151 r1151Den 0 1536 1172 518 805 r1151S0N1536 r1151S1536N1172
theorem r1151 : (∑ j : Row, |coeff 1151 j|) ≤ 8/10^11 :=
  close_row 1151 (p:=r1151Packed) (d:=r1151Den) (b:=1323) r1151Bits r1151Scale (by decide) r1151S0N2708
#print axioms r1151
end HopfSpec.MixedReport.FrozenRows.RowBatch
