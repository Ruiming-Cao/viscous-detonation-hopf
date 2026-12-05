import Round2uBatch2383P0
import Round2uBatch2383P1
import Round2uBatch2383P2
import Round2uBatch2383P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2383S0N1536 : Budget r2383Packed 2383 r2383Den 0 1536 96 := @join r2383Packed 2383 r2383Den 0 768 768 48 48 r2383Part0 r2383Part1
private theorem r2383S1536N1172 : Budget r2383Packed 2383 r2383Den 1536 1172 514 := @join r2383Packed 2383 r2383Den 1536 768 404 48 466 r2383Part2 r2383Part3
private theorem r2383S0N2708 : Budget r2383Packed 2383 r2383Den 0 2708 610 := @join r2383Packed 2383 r2383Den 0 1536 1172 96 514 r2383S0N1536 r2383S1536N1172
theorem r2383 : (∑ j : Row, |coeff 2383 j|) ≤ 8/10^11 :=
  close_row 2383 (p:=r2383Packed) (d:=r2383Den) (b:=610) r2383Bits r2383Scale (by decide) r2383S0N2708
#print axioms r2383
end HopfSpec.MixedReport.FrozenRows.RowBatch
