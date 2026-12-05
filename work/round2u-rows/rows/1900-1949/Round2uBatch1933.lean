import Round2uBatch1933P0
import Round2uBatch1933P1
import Round2uBatch1933P2
import Round2uBatch1933P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1933S0N1536 : Budget r1933Packed 1933 r1933Den 0 1536 96 := @join r1933Packed 1933 r1933Den 0 768 768 48 48 r1933Part0 r1933Part1
private theorem r1933S1536N1172 : Budget r1933Packed 1933 r1933Den 1536 1172 653 := @join r1933Packed 1933 r1933Den 1536 768 404 628 25 r1933Part2 r1933Part3
private theorem r1933S0N2708 : Budget r1933Packed 1933 r1933Den 0 2708 749 := @join r1933Packed 1933 r1933Den 0 1536 1172 96 653 r1933S0N1536 r1933S1536N1172
theorem r1933 : (∑ j : Row, |coeff 1933 j|) ≤ 8/10^11 :=
  close_row 1933 (p:=r1933Packed) (d:=r1933Den) (b:=749) r1933Bits r1933Scale (by decide) r1933S0N2708
#print axioms r1933
end HopfSpec.MixedReport.FrozenRows.RowBatch
