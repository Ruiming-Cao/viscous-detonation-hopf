import Round2uBatch1023P0
import Round2uBatch1023P1
import Round2uBatch1023P2
import Round2uBatch1023P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1023S0N1536 : Budget r1023Packed 1023 r1023Den 0 1536 609 := @join r1023Packed 1023 r1023Den 0 768 768 48 561 r1023Part0 r1023Part1
private theorem r1023S1536N1172 : Budget r1023Packed 1023 r1023Den 1536 1172 832 := @join r1023Packed 1023 r1023Den 1536 768 404 807 25 r1023Part2 r1023Part3
private theorem r1023S0N2708 : Budget r1023Packed 1023 r1023Den 0 2708 1441 := @join r1023Packed 1023 r1023Den 0 1536 1172 609 832 r1023S0N1536 r1023S1536N1172
theorem r1023 : (∑ j : Row, |coeff 1023 j|) ≤ 8/10^11 :=
  close_row 1023 (p:=r1023Packed) (d:=r1023Den) (b:=1441) r1023Bits r1023Scale (by decide) r1023S0N2708
#print axioms r1023
end HopfSpec.MixedReport.FrozenRows.RowBatch
