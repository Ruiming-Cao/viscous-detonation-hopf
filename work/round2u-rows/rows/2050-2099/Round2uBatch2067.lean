import Round2uBatch2067P0
import Round2uBatch2067P1
import Round2uBatch2067P2
import Round2uBatch2067P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2067S0N1536 : Budget r2067Packed 2067 r2067Den 0 1536 96 := @join r2067Packed 2067 r2067Den 0 768 768 48 48 r2067Part0 r2067Part1
private theorem r2067S1536N1172 : Budget r2067Packed 2067 r2067Den 1536 1172 230 := @join r2067Packed 2067 r2067Den 1536 768 404 205 25 r2067Part2 r2067Part3
private theorem r2067S0N2708 : Budget r2067Packed 2067 r2067Den 0 2708 326 := @join r2067Packed 2067 r2067Den 0 1536 1172 96 230 r2067S0N1536 r2067S1536N1172
theorem r2067 : (∑ j : Row, |coeff 2067 j|) ≤ 8/10^11 :=
  close_row 2067 (p:=r2067Packed) (d:=r2067Den) (b:=326) r2067Bits r2067Scale (by decide) r2067S0N2708
#print axioms r2067
end HopfSpec.MixedReport.FrozenRows.RowBatch
