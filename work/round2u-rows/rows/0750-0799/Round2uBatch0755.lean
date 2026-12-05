import Round2uBatch0755P0
import Round2uBatch0755P1
import Round2uBatch0755P2
import Round2uBatch0755P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0755S0N1536 : Budget r0755Packed 755 r0755Den 0 1536 893 := @join r0755Packed 755 r0755Den 0 768 768 101 792 r0755Part0 r0755Part1
private theorem r0755S1536N1172 : Budget r0755Packed 755 r0755Den 1536 1172 759 := @join r0755Packed 755 r0755Den 1536 768 404 734 25 r0755Part2 r0755Part3
private theorem r0755S0N2708 : Budget r0755Packed 755 r0755Den 0 2708 1652 := @join r0755Packed 755 r0755Den 0 1536 1172 893 759 r0755S0N1536 r0755S1536N1172
theorem r0755 : (∑ j : Row, |coeff 755 j|) ≤ 8/10^11 :=
  close_row 755 (p:=r0755Packed) (d:=r0755Den) (b:=1652) r0755Bits r0755Scale (by decide) r0755S0N2708
#print axioms r0755
end HopfSpec.MixedReport.FrozenRows.RowBatch
