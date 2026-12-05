import Round2uBatch0867P0
import Round2uBatch0867P1
import Round2uBatch0867P2
import Round2uBatch0867P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0867S0N1536 : Budget r0867Packed 867 r0867Den 0 1536 764 := @join r0867Packed 867 r0867Den 0 768 768 48 716 r0867Part0 r0867Part1
private theorem r0867S1536N1172 : Budget r0867Packed 867 r0867Den 1536 1172 777 := @join r0867Packed 867 r0867Den 1536 768 404 752 25 r0867Part2 r0867Part3
private theorem r0867S0N2708 : Budget r0867Packed 867 r0867Den 0 2708 1541 := @join r0867Packed 867 r0867Den 0 1536 1172 764 777 r0867S0N1536 r0867S1536N1172
theorem r0867 : (∑ j : Row, |coeff 867 j|) ≤ 8/10^11 :=
  close_row 867 (p:=r0867Packed) (d:=r0867Den) (b:=1541) r0867Bits r0867Scale (by decide) r0867S0N2708
#print axioms r0867
end HopfSpec.MixedReport.FrozenRows.RowBatch
