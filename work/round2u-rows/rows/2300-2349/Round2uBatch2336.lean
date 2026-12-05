import Round2uBatch2336P0
import Round2uBatch2336P1
import Round2uBatch2336P2
import Round2uBatch2336P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2336S0N1536 : Budget r2336Packed 2336 r2336Den 0 1536 96 := @join r2336Packed 2336 r2336Den 0 768 768 48 48 r2336Part0 r2336Part1
private theorem r2336S1536N1172 : Budget r2336Packed 2336 r2336Den 1536 1172 176 := @join r2336Packed 2336 r2336Den 1536 768 404 48 128 r2336Part2 r2336Part3
private theorem r2336S0N2708 : Budget r2336Packed 2336 r2336Den 0 2708 272 := @join r2336Packed 2336 r2336Den 0 1536 1172 96 176 r2336S0N1536 r2336S1536N1172
theorem r2336 : (∑ j : Row, |coeff 2336 j|) ≤ 8/10^11 :=
  close_row 2336 (p:=r2336Packed) (d:=r2336Den) (b:=272) r2336Bits r2336Scale (by decide) r2336S0N2708
#print axioms r2336
end HopfSpec.MixedReport.FrozenRows.RowBatch
