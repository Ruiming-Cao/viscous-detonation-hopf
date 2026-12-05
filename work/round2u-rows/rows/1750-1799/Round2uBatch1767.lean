import Round2uBatch1767P0
import Round2uBatch1767P1
import Round2uBatch1767P2
import Round2uBatch1767P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1767S0N1536 : Budget r1767Packed 1767 r1767Den 0 1536 96 := @join r1767Packed 1767 r1767Den 0 768 768 48 48 r1767Part0 r1767Part1
private theorem r1767S1536N1172 : Budget r1767Packed 1767 r1767Den 1536 1172 569 := @join r1767Packed 1767 r1767Den 1536 768 404 544 25 r1767Part2 r1767Part3
private theorem r1767S0N2708 : Budget r1767Packed 1767 r1767Den 0 2708 665 := @join r1767Packed 1767 r1767Den 0 1536 1172 96 569 r1767S0N1536 r1767S1536N1172
theorem r1767 : (∑ j : Row, |coeff 1767 j|) ≤ 8/10^11 :=
  close_row 1767 (p:=r1767Packed) (d:=r1767Den) (b:=665) r1767Bits r1767Scale (by decide) r1767S0N2708
#print axioms r1767
end HopfSpec.MixedReport.FrozenRows.RowBatch
