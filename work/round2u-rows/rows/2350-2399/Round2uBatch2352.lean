import Round2uBatch2352P0
import Round2uBatch2352P1
import Round2uBatch2352P2
import Round2uBatch2352P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2352S0N1536 : Budget r2352Packed 2352 r2352Den 0 1536 96 := @join r2352Packed 2352 r2352Den 0 768 768 48 48 r2352Part0 r2352Part1
private theorem r2352S1536N1172 : Budget r2352Packed 2352 r2352Den 1536 1172 217 := @join r2352Packed 2352 r2352Den 1536 768 404 48 169 r2352Part2 r2352Part3
private theorem r2352S0N2708 : Budget r2352Packed 2352 r2352Den 0 2708 313 := @join r2352Packed 2352 r2352Den 0 1536 1172 96 217 r2352S0N1536 r2352S1536N1172
theorem r2352 : (∑ j : Row, |coeff 2352 j|) ≤ 8/10^11 :=
  close_row 2352 (p:=r2352Packed) (d:=r2352Den) (b:=313) r2352Bits r2352Scale (by decide) r2352S0N2708
#print axioms r2352
end HopfSpec.MixedReport.FrozenRows.RowBatch
