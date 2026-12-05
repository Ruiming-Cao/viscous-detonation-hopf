import Round2uBatch1867P0
import Round2uBatch1867P1
import Round2uBatch1867P2
import Round2uBatch1867P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1867S0N1536 : Budget r1867Packed 1867 r1867Den 0 1536 96 := @join r1867Packed 1867 r1867Den 0 768 768 48 48 r1867Part0 r1867Part1
private theorem r1867S1536N1172 : Budget r1867Packed 1867 r1867Den 1536 1172 470 := @join r1867Packed 1867 r1867Den 1536 768 404 445 25 r1867Part2 r1867Part3
private theorem r1867S0N2708 : Budget r1867Packed 1867 r1867Den 0 2708 566 := @join r1867Packed 1867 r1867Den 0 1536 1172 96 470 r1867S0N1536 r1867S1536N1172
theorem r1867 : (∑ j : Row, |coeff 1867 j|) ≤ 8/10^11 :=
  close_row 1867 (p:=r1867Packed) (d:=r1867Den) (b:=566) r1867Bits r1867Scale (by decide) r1867S0N2708
#print axioms r1867
end HopfSpec.MixedReport.FrozenRows.RowBatch
