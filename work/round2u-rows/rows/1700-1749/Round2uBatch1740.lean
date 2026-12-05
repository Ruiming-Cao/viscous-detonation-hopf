import Round2uBatch1740P0
import Round2uBatch1740P1
import Round2uBatch1740P2
import Round2uBatch1740P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1740S0N1536 : Budget r1740Packed 1740 r1740Den 0 1536 96 := @join r1740Packed 1740 r1740Den 0 768 768 48 48 r1740Part0 r1740Part1
private theorem r1740S1536N1172 : Budget r1740Packed 1740 r1740Den 1536 1172 495 := @join r1740Packed 1740 r1740Den 1536 768 404 470 25 r1740Part2 r1740Part3
private theorem r1740S0N2708 : Budget r1740Packed 1740 r1740Den 0 2708 591 := @join r1740Packed 1740 r1740Den 0 1536 1172 96 495 r1740S0N1536 r1740S1536N1172
theorem r1740 : (∑ j : Row, |coeff 1740 j|) ≤ 8/10^11 :=
  close_row 1740 (p:=r1740Packed) (d:=r1740Den) (b:=591) r1740Bits r1740Scale (by decide) r1740S0N2708
#print axioms r1740
end HopfSpec.MixedReport.FrozenRows.RowBatch
