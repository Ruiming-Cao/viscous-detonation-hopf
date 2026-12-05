import Round2uBatch1937P0
import Round2uBatch1937P1
import Round2uBatch1937P2
import Round2uBatch1937P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1937S0N1536 : Budget r1937Packed 1937 r1937Den 0 1536 96 := @join r1937Packed 1937 r1937Den 0 768 768 48 48 r1937Part0 r1937Part1
private theorem r1937S1536N1172 : Budget r1937Packed 1937 r1937Den 1536 1172 556 := @join r1937Packed 1937 r1937Den 1536 768 404 531 25 r1937Part2 r1937Part3
private theorem r1937S0N2708 : Budget r1937Packed 1937 r1937Den 0 2708 652 := @join r1937Packed 1937 r1937Den 0 1536 1172 96 556 r1937S0N1536 r1937S1536N1172
theorem r1937 : (∑ j : Row, |coeff 1937 j|) ≤ 8/10^11 :=
  close_row 1937 (p:=r1937Packed) (d:=r1937Den) (b:=652) r1937Bits r1937Scale (by decide) r1937S0N2708
#print axioms r1937
end HopfSpec.MixedReport.FrozenRows.RowBatch
