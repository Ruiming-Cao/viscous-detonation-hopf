import Round2uBatch2143P0
import Round2uBatch2143P1
import Round2uBatch2143P2
import Round2uBatch2143P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2143S0N1536 : Budget r2143Packed 2143 r2143Den 0 1536 96 := @join r2143Packed 2143 r2143Den 0 768 768 48 48 r2143Part0 r2143Part1
private theorem r2143S1536N1172 : Budget r2143Packed 2143 r2143Den 1536 1172 155 := @join r2143Packed 2143 r2143Den 1536 768 404 130 25 r2143Part2 r2143Part3
private theorem r2143S0N2708 : Budget r2143Packed 2143 r2143Den 0 2708 251 := @join r2143Packed 2143 r2143Den 0 1536 1172 96 155 r2143S0N1536 r2143S1536N1172
theorem r2143 : (∑ j : Row, |coeff 2143 j|) ≤ 8/10^11 :=
  close_row 2143 (p:=r2143Packed) (d:=r2143Den) (b:=251) r2143Bits r2143Scale (by decide) r2143S0N2708
#print axioms r2143
end HopfSpec.MixedReport.FrozenRows.RowBatch
