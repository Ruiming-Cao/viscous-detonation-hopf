import Round2uBatch0341P0
import Round2uBatch0341P1
import Round2uBatch0341P2
import Round2uBatch0341P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0341S0N1536 : Budget r0341Packed 341 r0341Den 0 1536 2098 := @join r0341Packed 341 r0341Den 0 768 768 742 1356 r0341Part0 r0341Part1
private theorem r0341S1536N1172 : Budget r0341Packed 341 r0341Den 1536 1172 1400 := @join r0341Packed 341 r0341Den 1536 768 404 1375 25 r0341Part2 r0341Part3
private theorem r0341S0N2708 : Budget r0341Packed 341 r0341Den 0 2708 3498 := @join r0341Packed 341 r0341Den 0 1536 1172 2098 1400 r0341S0N1536 r0341S1536N1172
theorem r0341 : (∑ j : Row, |coeff 341 j|) ≤ 8/10^11 :=
  close_row 341 (p:=r0341Packed) (d:=r0341Den) (b:=3498) r0341Bits r0341Scale (by decide) r0341S0N2708
#print axioms r0341
end HopfSpec.MixedReport.FrozenRows.RowBatch
