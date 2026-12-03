import Round2uBatch0383P0
import Round2uBatch0383P1
import Round2uBatch0383P2
import Round2uBatch0383P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0383S0N1536 : Budget r0383Packed 383 r0383Den 0 1536 1219 := @join r0383Packed 383 r0383Den 0 768 768 441 778 r0383Part0 r0383Part1
private theorem r0383S1536N1172 : Budget r0383Packed 383 r0383Den 1536 1172 700 := @join r0383Packed 383 r0383Den 1536 768 404 675 25 r0383Part2 r0383Part3
private theorem r0383S0N2708 : Budget r0383Packed 383 r0383Den 0 2708 1919 := @join r0383Packed 383 r0383Den 0 1536 1172 1219 700 r0383S0N1536 r0383S1536N1172
theorem r0383 : (∑ j : Row, |coeff 383 j|) ≤ 8/10^11 :=
  close_row 383 (p:=r0383Packed) (d:=r0383Den) (b:=1919) r0383Bits r0383Scale (by decide) r0383S0N2708
#print axioms r0383
end HopfSpec.MixedReport.FrozenRows.RowBatch
