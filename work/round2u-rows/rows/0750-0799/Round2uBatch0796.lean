import Round2uBatch0796P0
import Round2uBatch0796P1
import Round2uBatch0796P2
import Round2uBatch0796P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0796S0N1536 : Budget r0796Packed 796 r0796Den 0 1536 604 := @join r0796Packed 796 r0796Den 0 768 768 48 556 r0796Part0 r0796Part1
private theorem r0796S1536N1172 : Budget r0796Packed 796 r0796Den 1536 1172 635 := @join r0796Packed 796 r0796Den 1536 768 404 610 25 r0796Part2 r0796Part3
private theorem r0796S0N2708 : Budget r0796Packed 796 r0796Den 0 2708 1239 := @join r0796Packed 796 r0796Den 0 1536 1172 604 635 r0796S0N1536 r0796S1536N1172
theorem r0796 : (∑ j : Row, |coeff 796 j|) ≤ 8/10^11 :=
  close_row 796 (p:=r0796Packed) (d:=r0796Den) (b:=1239) r0796Bits r0796Scale (by decide) r0796S0N2708
#print axioms r0796
end HopfSpec.MixedReport.FrozenRows.RowBatch
