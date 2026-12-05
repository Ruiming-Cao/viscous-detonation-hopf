import Round2uBatch2657P0
import Round2uBatch2657P1
import Round2uBatch2657P2
import Round2uBatch2657P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2657S0N1536 : Budget r2657Packed 2657 r2657Den 0 1536 96 := @join r2657Packed 2657 r2657Den 0 768 768 48 48 r2657Part0 r2657Part1
private theorem r2657S1536N1172 : Budget r2657Packed 2657 r2657Den 1536 1172 1274 := @join r2657Packed 2657 r2657Den 1536 768 404 48 1226 r2657Part2 r2657Part3
private theorem r2657S0N2708 : Budget r2657Packed 2657 r2657Den 0 2708 1370 := @join r2657Packed 2657 r2657Den 0 1536 1172 96 1274 r2657S0N1536 r2657S1536N1172
theorem r2657 : (∑ j : Row, |coeff 2657 j|) ≤ 8/10^11 :=
  close_row 2657 (p:=r2657Packed) (d:=r2657Den) (b:=1370) r2657Bits r2657Scale (by decide) r2657S0N2708
#print axioms r2657
end HopfSpec.MixedReport.FrozenRows.RowBatch
