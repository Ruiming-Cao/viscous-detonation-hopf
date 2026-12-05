import Round2uBatch2357P0
import Round2uBatch2357P1
import Round2uBatch2357P2
import Round2uBatch2357P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2357S0N1536 : Budget r2357Packed 2357 r2357Den 0 1536 96 := @join r2357Packed 2357 r2357Den 0 768 768 48 48 r2357Part0 r2357Part1
private theorem r2357S1536N1172 : Budget r2357Packed 2357 r2357Den 1536 1172 532 := @join r2357Packed 2357 r2357Den 1536 768 404 48 484 r2357Part2 r2357Part3
private theorem r2357S0N2708 : Budget r2357Packed 2357 r2357Den 0 2708 628 := @join r2357Packed 2357 r2357Den 0 1536 1172 96 532 r2357S0N1536 r2357S1536N1172
theorem r2357 : (∑ j : Row, |coeff 2357 j|) ≤ 8/10^11 :=
  close_row 2357 (p:=r2357Packed) (d:=r2357Den) (b:=628) r2357Bits r2357Scale (by decide) r2357S0N2708
#print axioms r2357
end HopfSpec.MixedReport.FrozenRows.RowBatch
