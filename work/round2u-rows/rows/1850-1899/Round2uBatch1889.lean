import Round2uBatch1889P0
import Round2uBatch1889P1
import Round2uBatch1889P2
import Round2uBatch1889P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1889S0N1536 : Budget r1889Packed 1889 r1889Den 0 1536 96 := @join r1889Packed 1889 r1889Den 0 768 768 48 48 r1889Part0 r1889Part1
private theorem r1889S1536N1172 : Budget r1889Packed 1889 r1889Den 1536 1172 646 := @join r1889Packed 1889 r1889Den 1536 768 404 621 25 r1889Part2 r1889Part3
private theorem r1889S0N2708 : Budget r1889Packed 1889 r1889Den 0 2708 742 := @join r1889Packed 1889 r1889Den 0 1536 1172 96 646 r1889S0N1536 r1889S1536N1172
theorem r1889 : (∑ j : Row, |coeff 1889 j|) ≤ 8/10^11 :=
  close_row 1889 (p:=r1889Packed) (d:=r1889Den) (b:=742) r1889Bits r1889Scale (by decide) r1889S0N2708
#print axioms r1889
end HopfSpec.MixedReport.FrozenRows.RowBatch
