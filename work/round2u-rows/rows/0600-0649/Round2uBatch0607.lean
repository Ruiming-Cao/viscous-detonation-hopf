import Round2uBatch0607P0
import Round2uBatch0607P1
import Round2uBatch0607P2
import Round2uBatch0607P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0607S0N1536 : Budget r0607Packed 607 r0607Den 0 1536 1005 := @join r0607Packed 607 r0607Den 0 768 768 227 778 r0607Part0 r0607Part1
private theorem r0607S1536N1172 : Budget r0607Packed 607 r0607Den 1536 1172 774 := @join r0607Packed 607 r0607Den 1536 768 404 749 25 r0607Part2 r0607Part3
private theorem r0607S0N2708 : Budget r0607Packed 607 r0607Den 0 2708 1779 := @join r0607Packed 607 r0607Den 0 1536 1172 1005 774 r0607S0N1536 r0607S1536N1172
theorem r0607 : (∑ j : Row, |coeff 607 j|) ≤ 8/10^11 :=
  close_row 607 (p:=r0607Packed) (d:=r0607Den) (b:=1779) r0607Bits r0607Scale (by decide) r0607S0N2708
#print axioms r0607
end HopfSpec.MixedReport.FrozenRows.RowBatch
