import Round2uBatch1123P0
import Round2uBatch1123P1
import Round2uBatch1123P2
import Round2uBatch1123P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1123S0N1536 : Budget r1123Packed 1123 r1123Den 0 1536 497 := @join r1123Packed 1123 r1123Den 0 768 768 48 449 r1123Part0 r1123Part1
private theorem r1123S1536N1172 : Budget r1123Packed 1123 r1123Den 1536 1172 838 := @join r1123Packed 1123 r1123Den 1536 768 404 813 25 r1123Part2 r1123Part3
private theorem r1123S0N2708 : Budget r1123Packed 1123 r1123Den 0 2708 1335 := @join r1123Packed 1123 r1123Den 0 1536 1172 497 838 r1123S0N1536 r1123S1536N1172
theorem r1123 : (∑ j : Row, |coeff 1123 j|) ≤ 8/10^11 :=
  close_row 1123 (p:=r1123Packed) (d:=r1123Den) (b:=1335) r1123Bits r1123Scale (by decide) r1123S0N2708
#print axioms r1123
end HopfSpec.MixedReport.FrozenRows.RowBatch
