import Round2uBatch1071P0
import Round2uBatch1071P1
import Round2uBatch1071P2
import Round2uBatch1071P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1071S0N1536 : Budget r1071Packed 1071 r1071Den 0 1536 614 := @join r1071Packed 1071 r1071Den 0 768 768 48 566 r1071Part0 r1071Part1
private theorem r1071S1536N1172 : Budget r1071Packed 1071 r1071Den 1536 1172 810 := @join r1071Packed 1071 r1071Den 1536 768 404 785 25 r1071Part2 r1071Part3
private theorem r1071S0N2708 : Budget r1071Packed 1071 r1071Den 0 2708 1424 := @join r1071Packed 1071 r1071Den 0 1536 1172 614 810 r1071S0N1536 r1071S1536N1172
theorem r1071 : (∑ j : Row, |coeff 1071 j|) ≤ 8/10^11 :=
  close_row 1071 (p:=r1071Packed) (d:=r1071Den) (b:=1424) r1071Bits r1071Scale (by decide) r1071S0N2708
#print axioms r1071
end HopfSpec.MixedReport.FrozenRows.RowBatch
