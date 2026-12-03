import Round2uBatch0747P0
import Round2uBatch0747P1
import Round2uBatch0747P2
import Round2uBatch0747P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0747S0N1536 : Budget r0747Packed 747 r0747Den 0 1536 896 := @join r0747Packed 747 r0747Den 0 768 768 106 790 r0747Part0 r0747Part1
private theorem r0747S1536N1172 : Budget r0747Packed 747 r0747Den 1536 1172 766 := @join r0747Packed 747 r0747Den 1536 768 404 741 25 r0747Part2 r0747Part3
private theorem r0747S0N2708 : Budget r0747Packed 747 r0747Den 0 2708 1662 := @join r0747Packed 747 r0747Den 0 1536 1172 896 766 r0747S0N1536 r0747S1536N1172
theorem r0747 : (∑ j : Row, |coeff 747 j|) ≤ 8/10^11 :=
  close_row 747 (p:=r0747Packed) (d:=r0747Den) (b:=1662) r0747Bits r0747Scale (by decide) r0747S0N2708
#print axioms r0747
end HopfSpec.MixedReport.FrozenRows.RowBatch
