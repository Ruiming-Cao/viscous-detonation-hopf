import Round2uBatch1129P0
import Round2uBatch1129P1
import Round2uBatch1129P2
import Round2uBatch1129P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1129S0N1536 : Budget r1129Packed 1129 r1129Den 0 1536 827 := @join r1129Packed 1129 r1129Den 0 768 768 48 779 r1129Part0 r1129Part1
private theorem r1129S1536N1172 : Budget r1129Packed 1129 r1129Den 1536 1172 1382 := @join r1129Packed 1129 r1129Den 1536 768 404 1357 25 r1129Part2 r1129Part3
private theorem r1129S0N2708 : Budget r1129Packed 1129 r1129Den 0 2708 2209 := @join r1129Packed 1129 r1129Den 0 1536 1172 827 1382 r1129S0N1536 r1129S1536N1172
theorem r1129 : (∑ j : Row, |coeff 1129 j|) ≤ 8/10^11 :=
  close_row 1129 (p:=r1129Packed) (d:=r1129Den) (b:=2209) r1129Bits r1129Scale (by decide) r1129S0N2708
#print axioms r1129
end HopfSpec.MixedReport.FrozenRows.RowBatch
