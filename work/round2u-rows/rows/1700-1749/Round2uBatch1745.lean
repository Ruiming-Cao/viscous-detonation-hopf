import Round2uBatch1745P0
import Round2uBatch1745P1
import Round2uBatch1745P2
import Round2uBatch1745P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1745S0N1536 : Budget r1745Packed 1745 r1745Den 0 1536 96 := @join r1745Packed 1745 r1745Den 0 768 768 48 48 r1745Part0 r1745Part1
private theorem r1745S1536N1172 : Budget r1745Packed 1745 r1745Den 1536 1172 1013 := @join r1745Packed 1745 r1745Den 1536 768 404 988 25 r1745Part2 r1745Part3
private theorem r1745S0N2708 : Budget r1745Packed 1745 r1745Den 0 2708 1109 := @join r1745Packed 1745 r1745Den 0 1536 1172 96 1013 r1745S0N1536 r1745S1536N1172
theorem r1745 : (∑ j : Row, |coeff 1745 j|) ≤ 8/10^11 :=
  close_row 1745 (p:=r1745Packed) (d:=r1745Den) (b:=1109) r1745Bits r1745Scale (by decide) r1745S0N2708
#print axioms r1745
end HopfSpec.MixedReport.FrozenRows.RowBatch
