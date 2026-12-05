import Round2uBatch1863P0
import Round2uBatch1863P1
import Round2uBatch1863P2
import Round2uBatch1863P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1863S0N1536 : Budget r1863Packed 1863 r1863Den 0 1536 96 := @join r1863Packed 1863 r1863Den 0 768 768 48 48 r1863Part0 r1863Part1
private theorem r1863S1536N1172 : Budget r1863Packed 1863 r1863Den 1536 1172 442 := @join r1863Packed 1863 r1863Den 1536 768 404 417 25 r1863Part2 r1863Part3
private theorem r1863S0N2708 : Budget r1863Packed 1863 r1863Den 0 2708 538 := @join r1863Packed 1863 r1863Den 0 1536 1172 96 442 r1863S0N1536 r1863S1536N1172
theorem r1863 : (∑ j : Row, |coeff 1863 j|) ≤ 8/10^11 :=
  close_row 1863 (p:=r1863Packed) (d:=r1863Den) (b:=538) r1863Bits r1863Scale (by decide) r1863S0N2708
#print axioms r1863
end HopfSpec.MixedReport.FrozenRows.RowBatch
