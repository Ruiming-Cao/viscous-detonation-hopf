import Round2uBatch1357P0
import Round2uBatch1357P1
import Round2uBatch1357P2
import Round2uBatch1357P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1357S0N1536 : Budget r1357Packed 1357 r1357Den 0 1536 439 := @join r1357Packed 1357 r1357Den 0 768 768 48 391 r1357Part0 r1357Part1
private theorem r1357S1536N1172 : Budget r1357Packed 1357 r1357Den 1536 1172 1420 := @join r1357Packed 1357 r1357Den 1536 768 404 1395 25 r1357Part2 r1357Part3
private theorem r1357S0N2708 : Budget r1357Packed 1357 r1357Den 0 2708 1859 := @join r1357Packed 1357 r1357Den 0 1536 1172 439 1420 r1357S0N1536 r1357S1536N1172
theorem r1357 : (∑ j : Row, |coeff 1357 j|) ≤ 8/10^11 :=
  close_row 1357 (p:=r1357Packed) (d:=r1357Den) (b:=1859) r1357Bits r1357Scale (by decide) r1357S0N2708
#print axioms r1357
end HopfSpec.MixedReport.FrozenRows.RowBatch
