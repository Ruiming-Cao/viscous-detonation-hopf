import Round2uBatch1039P0
import Round2uBatch1039P1
import Round2uBatch1039P2
import Round2uBatch1039P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1039S0N1536 : Budget r1039Packed 1039 r1039Den 0 1536 594 := @join r1039Packed 1039 r1039Den 0 768 768 48 546 r1039Part0 r1039Part1
private theorem r1039S1536N1172 : Budget r1039Packed 1039 r1039Den 1536 1172 801 := @join r1039Packed 1039 r1039Den 1536 768 404 776 25 r1039Part2 r1039Part3
private theorem r1039S0N2708 : Budget r1039Packed 1039 r1039Den 0 2708 1395 := @join r1039Packed 1039 r1039Den 0 1536 1172 594 801 r1039S0N1536 r1039S1536N1172
theorem r1039 : (∑ j : Row, |coeff 1039 j|) ≤ 8/10^11 :=
  close_row 1039 (p:=r1039Packed) (d:=r1039Den) (b:=1395) r1039Bits r1039Scale (by decide) r1039S0N2708
#print axioms r1039
end HopfSpec.MixedReport.FrozenRows.RowBatch
