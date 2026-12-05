import Round2uBatch1143P0
import Round2uBatch1143P1
import Round2uBatch1143P2
import Round2uBatch1143P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1143S0N1536 : Budget r1143Packed 1143 r1143Den 0 1536 492 := @join r1143Packed 1143 r1143Den 0 768 768 48 444 r1143Part0 r1143Part1
private theorem r1143S1536N1172 : Budget r1143Packed 1143 r1143Den 1536 1172 731 := @join r1143Packed 1143 r1143Den 1536 768 404 706 25 r1143Part2 r1143Part3
private theorem r1143S0N2708 : Budget r1143Packed 1143 r1143Den 0 2708 1223 := @join r1143Packed 1143 r1143Den 0 1536 1172 492 731 r1143S0N1536 r1143S1536N1172
theorem r1143 : (∑ j : Row, |coeff 1143 j|) ≤ 8/10^11 :=
  close_row 1143 (p:=r1143Packed) (d:=r1143Den) (b:=1223) r1143Bits r1143Scale (by decide) r1143S0N2708
#print axioms r1143
end HopfSpec.MixedReport.FrozenRows.RowBatch
