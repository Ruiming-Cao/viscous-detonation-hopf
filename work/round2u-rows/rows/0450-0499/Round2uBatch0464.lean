import Round2uBatch0464P0
import Round2uBatch0464P1
import Round2uBatch0464P2
import Round2uBatch0464P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0464S0N1536 : Budget r0464Packed 464 r0464Den 0 1536 773 := @join r0464Packed 464 r0464Den 0 768 768 249 524 r0464Part0 r0464Part1
private theorem r0464S1536N1172 : Budget r0464Packed 464 r0464Den 1536 1172 598 := @join r0464Packed 464 r0464Den 1536 768 404 573 25 r0464Part2 r0464Part3
private theorem r0464S0N2708 : Budget r0464Packed 464 r0464Den 0 2708 1371 := @join r0464Packed 464 r0464Den 0 1536 1172 773 598 r0464S0N1536 r0464S1536N1172
theorem r0464 : (∑ j : Row, |coeff 464 j|) ≤ 8/10^11 :=
  close_row 464 (p:=r0464Packed) (d:=r0464Den) (b:=1371) r0464Bits r0464Scale (by decide) r0464S0N2708
#print axioms r0464
end HopfSpec.MixedReport.FrozenRows.RowBatch
