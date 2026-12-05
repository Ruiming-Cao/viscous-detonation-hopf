import Round2uBatch2594P0
import Round2uBatch2594P1
import Round2uBatch2594P2
import Round2uBatch2594P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2594S0N1536 : Budget r2594Packed 2594 r2594Den 0 1536 96 := @join r2594Packed 2594 r2594Den 0 768 768 48 48 r2594Part0 r2594Part1
private theorem r2594S1536N1172 : Budget r2594Packed 2594 r2594Den 1536 1172 3851 := @join r2594Packed 2594 r2594Den 1536 768 404 48 3803 r2594Part2 r2594Part3
private theorem r2594S0N2708 : Budget r2594Packed 2594 r2594Den 0 2708 3947 := @join r2594Packed 2594 r2594Den 0 1536 1172 96 3851 r2594S0N1536 r2594S1536N1172
theorem r2594 : (∑ j : Row, |coeff 2594 j|) ≤ 8/10^11 :=
  close_row 2594 (p:=r2594Packed) (d:=r2594Den) (b:=3947) r2594Bits r2594Scale (by decide) r2594S0N2708
#print axioms r2594
end HopfSpec.MixedReport.FrozenRows.RowBatch
