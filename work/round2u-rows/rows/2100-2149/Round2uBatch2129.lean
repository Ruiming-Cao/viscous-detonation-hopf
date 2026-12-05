import Round2uBatch2129P0
import Round2uBatch2129P1
import Round2uBatch2129P2
import Round2uBatch2129P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2129S0N1536 : Budget r2129Packed 2129 r2129Den 0 1536 96 := @join r2129Packed 2129 r2129Den 0 768 768 48 48 r2129Part0 r2129Part1
private theorem r2129S1536N1172 : Budget r2129Packed 2129 r2129Den 1536 1172 246 := @join r2129Packed 2129 r2129Den 1536 768 404 221 25 r2129Part2 r2129Part3
private theorem r2129S0N2708 : Budget r2129Packed 2129 r2129Den 0 2708 342 := @join r2129Packed 2129 r2129Den 0 1536 1172 96 246 r2129S0N1536 r2129S1536N1172
theorem r2129 : (∑ j : Row, |coeff 2129 j|) ≤ 8/10^11 :=
  close_row 2129 (p:=r2129Packed) (d:=r2129Den) (b:=342) r2129Bits r2129Scale (by decide) r2129S0N2708
#print axioms r2129
end HopfSpec.MixedReport.FrozenRows.RowBatch
