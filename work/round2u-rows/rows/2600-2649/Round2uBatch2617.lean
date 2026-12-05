import Round2uBatch2617P0
import Round2uBatch2617P1
import Round2uBatch2617P2
import Round2uBatch2617P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2617S0N1536 : Budget r2617Packed 2617 r2617Den 0 1536 96 := @join r2617Packed 2617 r2617Den 0 768 768 48 48 r2617Part0 r2617Part1
private theorem r2617S1536N1172 : Budget r2617Packed 2617 r2617Den 1536 1172 1662 := @join r2617Packed 2617 r2617Den 1536 768 404 48 1614 r2617Part2 r2617Part3
private theorem r2617S0N2708 : Budget r2617Packed 2617 r2617Den 0 2708 1758 := @join r2617Packed 2617 r2617Den 0 1536 1172 96 1662 r2617S0N1536 r2617S1536N1172
theorem r2617 : (∑ j : Row, |coeff 2617 j|) ≤ 8/10^11 :=
  close_row 2617 (p:=r2617Packed) (d:=r2617Den) (b:=1758) r2617Bits r2617Scale (by decide) r2617S0N2708
#print axioms r2617
end HopfSpec.MixedReport.FrozenRows.RowBatch
