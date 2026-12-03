import Round2uBatch0143P0
import Round2uBatch0143P1
import Round2uBatch0143P2
import Round2uBatch0143P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0143S0N1536 : Budget r0143Packed 143 r0143Den 0 1536 1388 := @join r0143Packed 143 r0143Den 0 768 768 648 740 r0143Part0 r0143Part1
private theorem r0143S1536N1172 : Budget r0143Packed 143 r0143Den 1536 1172 810 := @join r0143Packed 143 r0143Den 1536 768 404 785 25 r0143Part2 r0143Part3
private theorem r0143S0N2708 : Budget r0143Packed 143 r0143Den 0 2708 2198 := @join r0143Packed 143 r0143Den 0 1536 1172 1388 810 r0143S0N1536 r0143S1536N1172
theorem r0143 : (∑ j : Row, |coeff 143 j|) ≤ 8/10^11 :=
  close_row 143 (p:=r0143Packed) (d:=r0143Den) (b:=2198) r0143Bits r0143Scale (by decide) r0143S0N2708
#print axioms r0143
end HopfSpec.MixedReport.FrozenRows.RowBatch
