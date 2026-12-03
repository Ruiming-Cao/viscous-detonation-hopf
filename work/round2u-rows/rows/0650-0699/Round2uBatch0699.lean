import Round2uBatch0699P0
import Round2uBatch0699P1
import Round2uBatch0699P2
import Round2uBatch0699P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0699S0N1536 : Budget r0699Packed 699 r0699Den 0 1536 882 := @join r0699Packed 699 r0699Den 0 768 768 153 729 r0699Part0 r0699Part1
private theorem r0699S1536N1172 : Budget r0699Packed 699 r0699Den 1536 1172 810 := @join r0699Packed 699 r0699Den 1536 768 404 785 25 r0699Part2 r0699Part3
private theorem r0699S0N2708 : Budget r0699Packed 699 r0699Den 0 2708 1692 := @join r0699Packed 699 r0699Den 0 1536 1172 882 810 r0699S0N1536 r0699S1536N1172
theorem r0699 : (∑ j : Row, |coeff 699 j|) ≤ 8/10^11 :=
  close_row 699 (p:=r0699Packed) (d:=r0699Den) (b:=1692) r0699Bits r0699Scale (by decide) r0699S0N2708
#print axioms r0699
end HopfSpec.MixedReport.FrozenRows.RowBatch
