import Round2uBatch1946P0
import Round2uBatch1946P1
import Round2uBatch1946P2
import Round2uBatch1946P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1946S0N1536 : Budget r1946Packed 1946 r1946Den 0 1536 96 := @join r1946Packed 1946 r1946Den 0 768 768 48 48 r1946Part0 r1946Part1
private theorem r1946S1536N1172 : Budget r1946Packed 1946 r1946Den 1536 1172 895 := @join r1946Packed 1946 r1946Den 1536 768 404 869 26 r1946Part2 r1946Part3
private theorem r1946S0N2708 : Budget r1946Packed 1946 r1946Den 0 2708 991 := @join r1946Packed 1946 r1946Den 0 1536 1172 96 895 r1946S0N1536 r1946S1536N1172
theorem r1946 : (∑ j : Row, |coeff 1946 j|) ≤ 8/10^11 :=
  close_row 1946 (p:=r1946Packed) (d:=r1946Den) (b:=991) r1946Bits r1946Scale (by decide) r1946S0N2708
#print axioms r1946
end HopfSpec.MixedReport.FrozenRows.RowBatch
