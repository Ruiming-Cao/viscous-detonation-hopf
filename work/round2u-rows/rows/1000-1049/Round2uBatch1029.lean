import Round2uBatch1029P0
import Round2uBatch1029P1
import Round2uBatch1029P2
import Round2uBatch1029P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1029S0N1536 : Budget r1029Packed 1029 r1029Den 0 1536 923 := @join r1029Packed 1029 r1029Den 0 768 768 48 875 r1029Part0 r1029Part1
private theorem r1029S1536N1172 : Budget r1029Packed 1029 r1029Den 1536 1172 1446 := @join r1029Packed 1029 r1029Den 1536 768 404 1421 25 r1029Part2 r1029Part3
private theorem r1029S0N2708 : Budget r1029Packed 1029 r1029Den 0 2708 2369 := @join r1029Packed 1029 r1029Den 0 1536 1172 923 1446 r1029S0N1536 r1029S1536N1172
theorem r1029 : (∑ j : Row, |coeff 1029 j|) ≤ 8/10^11 :=
  close_row 1029 (p:=r1029Packed) (d:=r1029Den) (b:=2369) r1029Bits r1029Scale (by decide) r1029S0N2708
#print axioms r1029
end HopfSpec.MixedReport.FrozenRows.RowBatch
