import Round2uBatch1897P0
import Round2uBatch1897P1
import Round2uBatch1897P2
import Round2uBatch1897P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1897S0N1536 : Budget r1897Packed 1897 r1897Den 0 1536 96 := @join r1897Packed 1897 r1897Den 0 768 768 48 48 r1897Part0 r1897Part1
private theorem r1897S1536N1172 : Budget r1897Packed 1897 r1897Den 1536 1172 704 := @join r1897Packed 1897 r1897Den 1536 768 404 679 25 r1897Part2 r1897Part3
private theorem r1897S0N2708 : Budget r1897Packed 1897 r1897Den 0 2708 800 := @join r1897Packed 1897 r1897Den 0 1536 1172 96 704 r1897S0N1536 r1897S1536N1172
theorem r1897 : (∑ j : Row, |coeff 1897 j|) ≤ 8/10^11 :=
  close_row 1897 (p:=r1897Packed) (d:=r1897Den) (b:=800) r1897Bits r1897Scale (by decide) r1897S0N2708
#print axioms r1897
end HopfSpec.MixedReport.FrozenRows.RowBatch
