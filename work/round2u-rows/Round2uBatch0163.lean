import Round2uBatch0163P0
import Round2uBatch0163P1
import Round2uBatch0163P2
import Round2uBatch0163P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0163S0N1536 : Budget r0163Packed 163 r0163Den 0 1536 1385 := @join r0163Packed 163 r0163Den 0 768 768 637 748 r0163Part0 r0163Part1
private theorem r0163S1536N1172 : Budget r0163Packed 163 r0163Den 1536 1172 783 := @join r0163Packed 163 r0163Den 1536 768 404 758 25 r0163Part2 r0163Part3
private theorem r0163S0N2708 : Budget r0163Packed 163 r0163Den 0 2708 2168 := @join r0163Packed 163 r0163Den 0 1536 1172 1385 783 r0163S0N1536 r0163S1536N1172
theorem r0163 : (∑ j : Row, |coeff 163 j|) ≤ 8/10^11 :=
  close_row 163 (p:=r0163Packed) (d:=r0163Den) (b:=2168) r0163Bits r0163Scale (by decide) r0163S0N2708
#print axioms r0163
end HopfSpec.MixedReport.FrozenRows.RowBatch
