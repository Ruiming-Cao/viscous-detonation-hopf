import Round2uBatch0695P0
import Round2uBatch0695P1
import Round2uBatch0695P2
import Round2uBatch0695P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0695S0N1536 : Budget r0695Packed 695 r0695Den 0 1536 919 := @join r0695Packed 695 r0695Den 0 768 768 156 763 r0695Part0 r0695Part1
private theorem r0695S1536N1172 : Budget r0695Packed 695 r0695Den 1536 1172 841 := @join r0695Packed 695 r0695Den 1536 768 404 816 25 r0695Part2 r0695Part3
private theorem r0695S0N2708 : Budget r0695Packed 695 r0695Den 0 2708 1760 := @join r0695Packed 695 r0695Den 0 1536 1172 919 841 r0695S0N1536 r0695S1536N1172
theorem r0695 : (∑ j : Row, |coeff 695 j|) ≤ 8/10^11 :=
  close_row 695 (p:=r0695Packed) (d:=r0695Den) (b:=1760) r0695Bits r0695Scale (by decide) r0695S0N2708
#print axioms r0695
end HopfSpec.MixedReport.FrozenRows.RowBatch
