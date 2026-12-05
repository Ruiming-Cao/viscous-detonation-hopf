import Round2uBatch1014P0
import Round2uBatch1014P1
import Round2uBatch1014P2
import Round2uBatch1014P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1014S0N1536 : Budget r1014Packed 1014 r1014Den 0 1536 1732 := @join r1014Packed 1014 r1014Den 0 768 768 48 1684 r1014Part0 r1014Part1
private theorem r1014S1536N1172 : Budget r1014Packed 1014 r1014Den 1536 1172 2368 := @join r1014Packed 1014 r1014Den 1536 768 404 2342 26 r1014Part2 r1014Part3
private theorem r1014S0N2708 : Budget r1014Packed 1014 r1014Den 0 2708 4100 := @join r1014Packed 1014 r1014Den 0 1536 1172 1732 2368 r1014S0N1536 r1014S1536N1172
theorem r1014 : (∑ j : Row, |coeff 1014 j|) ≤ 8/10^11 :=
  close_row 1014 (p:=r1014Packed) (d:=r1014Den) (b:=4100) r1014Bits r1014Scale (by decide) r1014S0N2708
#print axioms r1014
end HopfSpec.MixedReport.FrozenRows.RowBatch
