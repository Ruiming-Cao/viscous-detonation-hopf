import Round2uBatch2258P0
import Round2uBatch2258P1
import Round2uBatch2258P2
import Round2uBatch2258P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2258S0N1536 : Budget r2258Packed 2258 r2258Den 0 1536 96 := @join r2258Packed 2258 r2258Den 0 768 768 48 48 r2258Part0 r2258Part1
private theorem r2258S1536N1172 : Budget r2258Packed 2258 r2258Den 1536 1172 276 := @join r2258Packed 2258 r2258Den 1536 768 404 177 99 r2258Part2 r2258Part3
private theorem r2258S0N2708 : Budget r2258Packed 2258 r2258Den 0 2708 372 := @join r2258Packed 2258 r2258Den 0 1536 1172 96 276 r2258S0N1536 r2258S1536N1172
theorem r2258 : (∑ j : Row, |coeff 2258 j|) ≤ 8/10^11 :=
  close_row 2258 (p:=r2258Packed) (d:=r2258Den) (b:=372) r2258Bits r2258Scale (by decide) r2258S0N2708
#print axioms r2258
end HopfSpec.MixedReport.FrozenRows.RowBatch
