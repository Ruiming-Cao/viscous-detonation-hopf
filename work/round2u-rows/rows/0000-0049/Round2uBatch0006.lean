import Round2uBatch0006P0
import Round2uBatch0006P1
import Round2uBatch0006P2
import Round2uBatch0006P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0006S0N1536 : Budget r0006Packed 6 r0006Den 0 1536 4579 := @join r0006Packed 6 r0006Den 0 768 768 2166 2413 r0006Part0 r0006Part1
private theorem r0006S1536N1172 : Budget r0006Packed 6 r0006Den 1536 1172 2372 := @join r0006Packed 6 r0006Den 1536 768 404 2347 25 r0006Part2 r0006Part3
private theorem r0006S0N2708 : Budget r0006Packed 6 r0006Den 0 2708 6951 := @join r0006Packed 6 r0006Den 0 1536 1172 4579 2372 r0006S0N1536 r0006S1536N1172
theorem r0006 : (∑ j : Row, |coeff 6 j|) ≤ 8/10^11 :=
  close_row 6 (p:=r0006Packed) (d:=r0006Den) (b:=6951) r0006Bits r0006Scale (by decide) r0006S0N2708
#print axioms r0006
end HopfSpec.MixedReport.FrozenRows.RowBatch
