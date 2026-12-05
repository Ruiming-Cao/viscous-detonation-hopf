import Round2uBatch1703P0
import Round2uBatch1703P1
import Round2uBatch1703P2
import Round2uBatch1703P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1703S0N1536 : Budget r1703Packed 1703 r1703Den 0 1536 96 := @join r1703Packed 1703 r1703Den 0 768 768 48 48 r1703Part0 r1703Part1
private theorem r1703S1536N1172 : Budget r1703Packed 1703 r1703Den 1536 1172 714 := @join r1703Packed 1703 r1703Den 1536 768 404 689 25 r1703Part2 r1703Part3
private theorem r1703S0N2708 : Budget r1703Packed 1703 r1703Den 0 2708 810 := @join r1703Packed 1703 r1703Den 0 1536 1172 96 714 r1703S0N1536 r1703S1536N1172
theorem r1703 : (∑ j : Row, |coeff 1703 j|) ≤ 8/10^11 :=
  close_row 1703 (p:=r1703Packed) (d:=r1703Den) (b:=810) r1703Bits r1703Scale (by decide) r1703S0N2708
#print axioms r1703
end HopfSpec.MixedReport.FrozenRows.RowBatch
