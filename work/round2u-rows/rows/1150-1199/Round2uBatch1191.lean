import Round2uBatch1191P0
import Round2uBatch1191P1
import Round2uBatch1191P2
import Round2uBatch1191P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1191S0N1536 : Budget r1191Packed 1191 r1191Den 0 1536 495 := @join r1191Packed 1191 r1191Den 0 768 768 48 447 r1191Part0 r1191Part1
private theorem r1191S1536N1172 : Budget r1191Packed 1191 r1191Den 1536 1172 767 := @join r1191Packed 1191 r1191Den 1536 768 404 742 25 r1191Part2 r1191Part3
private theorem r1191S0N2708 : Budget r1191Packed 1191 r1191Den 0 2708 1262 := @join r1191Packed 1191 r1191Den 0 1536 1172 495 767 r1191S0N1536 r1191S1536N1172
theorem r1191 : (∑ j : Row, |coeff 1191 j|) ≤ 8/10^11 :=
  close_row 1191 (p:=r1191Packed) (d:=r1191Den) (b:=1262) r1191Bits r1191Scale (by decide) r1191S0N2708
#print axioms r1191
end HopfSpec.MixedReport.FrozenRows.RowBatch
