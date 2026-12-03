import Round2uBatch0424P0
import Round2uBatch0424P1
import Round2uBatch0424P2
import Round2uBatch0424P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0424S0N1536 : Budget r0424Packed 424 r0424Den 0 1536 848 := @join r0424Packed 424 r0424Den 0 768 768 279 569 r0424Part0 r0424Part1
private theorem r0424S1536N1172 : Budget r0424Packed 424 r0424Den 1536 1172 612 := @join r0424Packed 424 r0424Den 1536 768 404 587 25 r0424Part2 r0424Part3
private theorem r0424S0N2708 : Budget r0424Packed 424 r0424Den 0 2708 1460 := @join r0424Packed 424 r0424Den 0 1536 1172 848 612 r0424S0N1536 r0424S1536N1172
theorem r0424 : (∑ j : Row, |coeff 424 j|) ≤ 8/10^11 :=
  close_row 424 (p:=r0424Packed) (d:=r0424Den) (b:=1460) r0424Bits r0424Scale (by decide) r0424S0N2708
#print axioms r0424
end HopfSpec.MixedReport.FrozenRows.RowBatch
