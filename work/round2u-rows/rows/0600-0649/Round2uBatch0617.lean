import Round2uBatch0617P0
import Round2uBatch0617P1
import Round2uBatch0617P2
import Round2uBatch0617P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0617S0N1536 : Budget r0617Packed 617 r0617Den 0 1536 1631 := @join r0617Packed 617 r0617Den 0 768 768 322 1309 r0617Part0 r0617Part1
private theorem r0617S1536N1172 : Budget r0617Packed 617 r0617Den 1536 1172 1355 := @join r0617Packed 617 r0617Den 1536 768 404 1330 25 r0617Part2 r0617Part3
private theorem r0617S0N2708 : Budget r0617Packed 617 r0617Den 0 2708 2986 := @join r0617Packed 617 r0617Den 0 1536 1172 1631 1355 r0617S0N1536 r0617S1536N1172
theorem r0617 : (∑ j : Row, |coeff 617 j|) ≤ 8/10^11 :=
  close_row 617 (p:=r0617Packed) (d:=r0617Den) (b:=2986) r0617Bits r0617Scale (by decide) r0617S0N2708
#print axioms r0617
end HopfSpec.MixedReport.FrozenRows.RowBatch
