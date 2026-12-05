import Round2uBatch1383P0
import Round2uBatch1383P1
import Round2uBatch1383P2
import Round2uBatch1383P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1383S0N1536 : Budget r1383Packed 1383 r1383Den 0 1536 279 := @join r1383Packed 1383 r1383Den 0 768 768 48 231 r1383Part0 r1383Part1
private theorem r1383S1536N1172 : Budget r1383Packed 1383 r1383Den 1536 1172 767 := @join r1383Packed 1383 r1383Den 1536 768 404 742 25 r1383Part2 r1383Part3
private theorem r1383S0N2708 : Budget r1383Packed 1383 r1383Den 0 2708 1046 := @join r1383Packed 1383 r1383Den 0 1536 1172 279 767 r1383S0N1536 r1383S1536N1172
theorem r1383 : (∑ j : Row, |coeff 1383 j|) ≤ 8/10^11 :=
  close_row 1383 (p:=r1383Packed) (d:=r1383Den) (b:=1046) r1383Bits r1383Scale (by decide) r1383S0N2708
#print axioms r1383
end HopfSpec.MixedReport.FrozenRows.RowBatch
