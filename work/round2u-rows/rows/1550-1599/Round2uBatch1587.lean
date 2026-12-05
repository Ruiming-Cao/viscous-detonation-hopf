import Round2uBatch1587P0
import Round2uBatch1587P1
import Round2uBatch1587P2
import Round2uBatch1587P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1587S0N1536 : Budget r1587Packed 1587 r1587Den 0 1536 96 := @join r1587Packed 1587 r1587Den 0 768 768 48 48 r1587Part0 r1587Part1
private theorem r1587S1536N1172 : Budget r1587Packed 1587 r1587Den 1536 1172 819 := @join r1587Packed 1587 r1587Den 1536 768 404 794 25 r1587Part2 r1587Part3
private theorem r1587S0N2708 : Budget r1587Packed 1587 r1587Den 0 2708 915 := @join r1587Packed 1587 r1587Den 0 1536 1172 96 819 r1587S0N1536 r1587S1536N1172
theorem r1587 : (∑ j : Row, |coeff 1587 j|) ≤ 8/10^11 :=
  close_row 1587 (p:=r1587Packed) (d:=r1587Den) (b:=915) r1587Bits r1587Scale (by decide) r1587S0N2708
#print axioms r1587
end HopfSpec.MixedReport.FrozenRows.RowBatch
