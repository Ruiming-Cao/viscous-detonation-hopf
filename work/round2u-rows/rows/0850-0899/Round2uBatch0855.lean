import Round2uBatch0855P0
import Round2uBatch0855P1
import Round2uBatch0855P2
import Round2uBatch0855P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0855S0N1536 : Budget r0855Packed 855 r0855Den 0 1536 742 := @join r0855Packed 855 r0855Den 0 768 768 48 694 r0855Part0 r0855Part1
private theorem r0855S1536N1172 : Budget r0855Packed 855 r0855Den 1536 1172 806 := @join r0855Packed 855 r0855Den 1536 768 404 781 25 r0855Part2 r0855Part3
private theorem r0855S0N2708 : Budget r0855Packed 855 r0855Den 0 2708 1548 := @join r0855Packed 855 r0855Den 0 1536 1172 742 806 r0855S0N1536 r0855S1536N1172
theorem r0855 : (∑ j : Row, |coeff 855 j|) ≤ 8/10^11 :=
  close_row 855 (p:=r0855Packed) (d:=r0855Den) (b:=1548) r0855Bits r0855Scale (by decide) r0855S0N2708
#print axioms r0855
end HopfSpec.MixedReport.FrozenRows.RowBatch
