import Round2uBatch0595P0
import Round2uBatch0595P1
import Round2uBatch0595P2
import Round2uBatch0595P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0595S0N1536 : Budget r0595Packed 595 r0595Den 0 1536 974 := @join r0595Packed 595 r0595Den 0 768 768 242 732 r0595Part0 r0595Part1
private theorem r0595S1536N1172 : Budget r0595Packed 595 r0595Den 1536 1172 783 := @join r0595Packed 595 r0595Den 1536 768 404 758 25 r0595Part2 r0595Part3
private theorem r0595S0N2708 : Budget r0595Packed 595 r0595Den 0 2708 1757 := @join r0595Packed 595 r0595Den 0 1536 1172 974 783 r0595S0N1536 r0595S1536N1172
theorem r0595 : (∑ j : Row, |coeff 595 j|) ≤ 8/10^11 :=
  close_row 595 (p:=r0595Packed) (d:=r0595Den) (b:=1757) r0595Bits r0595Scale (by decide) r0595S0N2708
#print axioms r0595
end HopfSpec.MixedReport.FrozenRows.RowBatch
