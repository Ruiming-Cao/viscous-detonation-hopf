import Round2uBatch0080P0
import Round2uBatch0080P1
import Round2uBatch0080P2
import Round2uBatch0080P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0080S0N1536 : Budget r0080Packed 80 r0080Den 0 1536 1077 := @join r0080Packed 80 r0080Den 0 768 768 491 586 r0080Part0 r0080Part1
private theorem r0080S1536N1172 : Budget r0080Packed 80 r0080Den 1536 1172 651 := @join r0080Packed 80 r0080Den 1536 768 404 626 25 r0080Part2 r0080Part3
private theorem r0080S0N2708 : Budget r0080Packed 80 r0080Den 0 2708 1728 := @join r0080Packed 80 r0080Den 0 1536 1172 1077 651 r0080S0N1536 r0080S1536N1172
theorem r0080 : (∑ j : Row, |coeff 80 j|) ≤ 8/10^11 :=
  close_row 80 (p:=r0080Packed) (d:=r0080Den) (b:=1728) r0080Bits r0080Scale (by decide) r0080S0N2708
#print axioms r0080
end HopfSpec.MixedReport.FrozenRows.RowBatch
