import Round2uBatch1723P0
import Round2uBatch1723P1
import Round2uBatch1723P2
import Round2uBatch1723P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1723S0N1536 : Budget r1723Packed 1723 r1723Den 0 1536 96 := @join r1723Packed 1723 r1723Den 0 768 768 48 48 r1723Part0 r1723Part1
private theorem r1723S1536N1172 : Budget r1723Packed 1723 r1723Den 1536 1172 652 := @join r1723Packed 1723 r1723Den 1536 768 404 627 25 r1723Part2 r1723Part3
private theorem r1723S0N2708 : Budget r1723Packed 1723 r1723Den 0 2708 748 := @join r1723Packed 1723 r1723Den 0 1536 1172 96 652 r1723S0N1536 r1723S1536N1172
theorem r1723 : (∑ j : Row, |coeff 1723 j|) ≤ 8/10^11 :=
  close_row 1723 (p:=r1723Packed) (d:=r1723Den) (b:=748) r1723Bits r1723Scale (by decide) r1723S0N2708
#print axioms r1723
end HopfSpec.MixedReport.FrozenRows.RowBatch
