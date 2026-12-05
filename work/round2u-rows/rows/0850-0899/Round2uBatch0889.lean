import Round2uBatch0889P0
import Round2uBatch0889P1
import Round2uBatch0889P2
import Round2uBatch0889P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0889S0N1536 : Budget r0889Packed 889 r0889Den 0 1536 1204 := @join r0889Packed 889 r0889Den 0 768 768 48 1156 r0889Part0 r0889Part1
private theorem r0889S1536N1172 : Budget r0889Packed 889 r0889Den 1536 1172 1362 := @join r0889Packed 889 r0889Den 1536 768 404 1337 25 r0889Part2 r0889Part3
private theorem r0889S0N2708 : Budget r0889Packed 889 r0889Den 0 2708 2566 := @join r0889Packed 889 r0889Den 0 1536 1172 1204 1362 r0889S0N1536 r0889S1536N1172
theorem r0889 : (∑ j : Row, |coeff 889 j|) ≤ 8/10^11 :=
  close_row 889 (p:=r0889Packed) (d:=r0889Den) (b:=2566) r0889Bits r0889Scale (by decide) r0889S0N2708
#print axioms r0889
end HopfSpec.MixedReport.FrozenRows.RowBatch
