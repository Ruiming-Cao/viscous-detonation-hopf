import Round2uBatch0587P0
import Round2uBatch0587P1
import Round2uBatch0587P2
import Round2uBatch0587P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0587S0N1536 : Budget r0587Packed 587 r0587Den 0 1536 993 := @join r0587Packed 587 r0587Den 0 768 768 242 751 r0587Part0 r0587Part1
private theorem r0587S1536N1172 : Budget r0587Packed 587 r0587Den 1536 1172 826 := @join r0587Packed 587 r0587Den 1536 768 404 801 25 r0587Part2 r0587Part3
private theorem r0587S0N2708 : Budget r0587Packed 587 r0587Den 0 2708 1819 := @join r0587Packed 587 r0587Den 0 1536 1172 993 826 r0587S0N1536 r0587S1536N1172
theorem r0587 : (∑ j : Row, |coeff 587 j|) ≤ 8/10^11 :=
  close_row 587 (p:=r0587Packed) (d:=r0587Den) (b:=1819) r0587Bits r0587Scale (by decide) r0587S0N2708
#print axioms r0587
end HopfSpec.MixedReport.FrozenRows.RowBatch
