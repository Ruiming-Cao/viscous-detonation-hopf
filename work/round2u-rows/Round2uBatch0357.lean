import Round2uBatch0357P0
import Round2uBatch0357P1
import Round2uBatch0357P2
import Round2uBatch0357P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0357S0N1536 : Budget r0357Packed 357 r0357Den 0 1536 1992 := @join r0357Packed 357 r0357Den 0 768 768 712 1280 r0357Part0 r0357Part1
private theorem r0357S1536N1172 : Budget r0357Packed 357 r0357Den 1536 1172 1412 := @join r0357Packed 357 r0357Den 1536 768 404 1387 25 r0357Part2 r0357Part3
private theorem r0357S0N2708 : Budget r0357Packed 357 r0357Den 0 2708 3404 := @join r0357Packed 357 r0357Den 0 1536 1172 1992 1412 r0357S0N1536 r0357S1536N1172
theorem r0357 : (∑ j : Row, |coeff 357 j|) ≤ 8/10^11 :=
  close_row 357 (p:=r0357Packed) (d:=r0357Den) (b:=3404) r0357Bits r0357Scale (by decide) r0357S0N2708
#print axioms r0357
end HopfSpec.MixedReport.FrozenRows.RowBatch
