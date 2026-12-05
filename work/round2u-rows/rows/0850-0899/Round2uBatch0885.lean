import Round2uBatch0885P0
import Round2uBatch0885P1
import Round2uBatch0885P2
import Round2uBatch0885P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0885S0N1536 : Budget r0885Packed 885 r0885Den 0 1536 1260 := @join r0885Packed 885 r0885Den 0 768 768 48 1212 r0885Part0 r0885Part1
private theorem r0885S1536N1172 : Budget r0885Packed 885 r0885Den 1536 1172 1438 := @join r0885Packed 885 r0885Den 1536 768 404 1413 25 r0885Part2 r0885Part3
private theorem r0885S0N2708 : Budget r0885Packed 885 r0885Den 0 2708 2698 := @join r0885Packed 885 r0885Den 0 1536 1172 1260 1438 r0885S0N1536 r0885S1536N1172
theorem r0885 : (∑ j : Row, |coeff 885 j|) ≤ 8/10^11 :=
  close_row 885 (p:=r0885Packed) (d:=r0885Den) (b:=2698) r0885Bits r0885Scale (by decide) r0885S0N2708
#print axioms r0885
end HopfSpec.MixedReport.FrozenRows.RowBatch
