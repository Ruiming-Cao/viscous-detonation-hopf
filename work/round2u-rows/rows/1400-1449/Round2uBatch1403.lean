import Round2uBatch1403P0
import Round2uBatch1403P1
import Round2uBatch1403P2
import Round2uBatch1403P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1403S0N1536 : Budget r1403Packed 1403 r1403Den 0 1536 281 := @join r1403Packed 1403 r1403Den 0 768 768 48 233 r1403Part0 r1403Part1
private theorem r1403S1536N1172 : Budget r1403Packed 1403 r1403Den 1536 1172 779 := @join r1403Packed 1403 r1403Den 1536 768 404 754 25 r1403Part2 r1403Part3
private theorem r1403S0N2708 : Budget r1403Packed 1403 r1403Den 0 2708 1060 := @join r1403Packed 1403 r1403Den 0 1536 1172 281 779 r1403S0N1536 r1403S1536N1172
theorem r1403 : (∑ j : Row, |coeff 1403 j|) ≤ 8/10^11 :=
  close_row 1403 (p:=r1403Packed) (d:=r1403Den) (b:=1060) r1403Bits r1403Scale (by decide) r1403S0N2708
#print axioms r1403
end HopfSpec.MixedReport.FrozenRows.RowBatch
