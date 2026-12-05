import Round2uBatch1122P0
import Round2uBatch1122P1
import Round2uBatch1122P2
import Round2uBatch1122P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1122S0N1536 : Budget r1122Packed 1122 r1122Den 0 1536 1419 := @join r1122Packed 1122 r1122Den 0 768 768 48 1371 r1122Part0 r1122Part1
private theorem r1122S1536N1172 : Budget r1122Packed 1122 r1122Den 1536 1172 2407 := @join r1122Packed 1122 r1122Den 1536 768 404 2382 25 r1122Part2 r1122Part3
private theorem r1122S0N2708 : Budget r1122Packed 1122 r1122Den 0 2708 3826 := @join r1122Packed 1122 r1122Den 0 1536 1172 1419 2407 r1122S0N1536 r1122S1536N1172
theorem r1122 : (∑ j : Row, |coeff 1122 j|) ≤ 8/10^11 :=
  close_row 1122 (p:=r1122Packed) (d:=r1122Den) (b:=3826) r1122Bits r1122Scale (by decide) r1122S0N2708
#print axioms r1122
end HopfSpec.MixedReport.FrozenRows.RowBatch
