import Round2uBatch2210P0
import Round2uBatch2210P1
import Round2uBatch2210P2
import Round2uBatch2210P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2210S0N1536 : Budget r2210Packed 2210 r2210Den 0 1536 96 := @join r2210Packed 2210 r2210Den 0 768 768 48 48 r2210Part0 r2210Part1
private theorem r2210S1536N1172 : Budget r2210Packed 2210 r2210Den 1536 1172 243 := @join r2210Packed 2210 r2210Den 1536 768 404 205 38 r2210Part2 r2210Part3
private theorem r2210S0N2708 : Budget r2210Packed 2210 r2210Den 0 2708 339 := @join r2210Packed 2210 r2210Den 0 1536 1172 96 243 r2210S0N1536 r2210S1536N1172
theorem r2210 : (∑ j : Row, |coeff 2210 j|) ≤ 8/10^11 :=
  close_row 2210 (p:=r2210Packed) (d:=r2210Den) (b:=339) r2210Bits r2210Scale (by decide) r2210S0N2708
#print axioms r2210
end HopfSpec.MixedReport.FrozenRows.RowBatch
