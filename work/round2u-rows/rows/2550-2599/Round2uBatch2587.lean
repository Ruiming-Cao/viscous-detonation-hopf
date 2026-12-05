import Round2uBatch2587P0
import Round2uBatch2587P1
import Round2uBatch2587P2
import Round2uBatch2587P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2587S0N1536 : Budget r2587Packed 2587 r2587Den 0 1536 96 := @join r2587Packed 2587 r2587Den 0 768 768 48 48 r2587Part0 r2587Part1
private theorem r2587S1536N1172 : Budget r2587Packed 2587 r2587Den 1536 1172 594 := @join r2587Packed 2587 r2587Den 1536 768 404 48 546 r2587Part2 r2587Part3
private theorem r2587S0N2708 : Budget r2587Packed 2587 r2587Den 0 2708 690 := @join r2587Packed 2587 r2587Den 0 1536 1172 96 594 r2587S0N1536 r2587S1536N1172
theorem r2587 : (∑ j : Row, |coeff 2587 j|) ≤ 8/10^11 :=
  close_row 2587 (p:=r2587Packed) (d:=r2587Den) (b:=690) r2587Bits r2587Scale (by decide) r2587S0N2708
#print axioms r2587
end HopfSpec.MixedReport.FrozenRows.RowBatch
