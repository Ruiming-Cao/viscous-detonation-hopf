import Round2uBatch0835P0
import Round2uBatch0835P1
import Round2uBatch0835P2
import Round2uBatch0835P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0835S0N1536 : Budget r0835Packed 835 r0835Den 0 1536 819 := @join r0835Packed 835 r0835Den 0 768 768 48 771 r0835Part0 r0835Part1
private theorem r0835S1536N1172 : Budget r0835Packed 835 r0835Den 1536 1172 761 := @join r0835Packed 835 r0835Den 1536 768 404 736 25 r0835Part2 r0835Part3
private theorem r0835S0N2708 : Budget r0835Packed 835 r0835Den 0 2708 1580 := @join r0835Packed 835 r0835Den 0 1536 1172 819 761 r0835S0N1536 r0835S1536N1172
theorem r0835 : (∑ j : Row, |coeff 835 j|) ≤ 8/10^11 :=
  close_row 835 (p:=r0835Packed) (d:=r0835Den) (b:=1580) r0835Bits r0835Scale (by decide) r0835S0N2708
#print axioms r0835
end HopfSpec.MixedReport.FrozenRows.RowBatch
