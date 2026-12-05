import Round2uBatch1064P0
import Round2uBatch1064P1
import Round2uBatch1064P2
import Round2uBatch1064P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1064S0N1536 : Budget r1064Packed 1064 r1064Den 0 1536 478 := @join r1064Packed 1064 r1064Den 0 768 768 48 430 r1064Part0 r1064Part1
private theorem r1064S1536N1172 : Budget r1064Packed 1064 r1064Den 1536 1172 616 := @join r1064Packed 1064 r1064Den 1536 768 404 591 25 r1064Part2 r1064Part3
private theorem r1064S0N2708 : Budget r1064Packed 1064 r1064Den 0 2708 1094 := @join r1064Packed 1064 r1064Den 0 1536 1172 478 616 r1064S0N1536 r1064S1536N1172
theorem r1064 : (∑ j : Row, |coeff 1064 j|) ≤ 8/10^11 :=
  close_row 1064 (p:=r1064Packed) (d:=r1064Den) (b:=1094) r1064Bits r1064Scale (by decide) r1064S0N2708
#print axioms r1064
end HopfSpec.MixedReport.FrozenRows.RowBatch
