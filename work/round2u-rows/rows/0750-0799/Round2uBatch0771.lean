import Round2uBatch0771P0
import Round2uBatch0771P1
import Round2uBatch0771P2
import Round2uBatch0771P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0771S0N1536 : Budget r0771Packed 771 r0771Den 0 1536 872 := @join r0771Packed 771 r0771Den 0 768 768 73 799 r0771Part0 r0771Part1
private theorem r0771S1536N1172 : Budget r0771Packed 771 r0771Den 1536 1172 834 := @join r0771Packed 771 r0771Den 1536 768 404 809 25 r0771Part2 r0771Part3
private theorem r0771S0N2708 : Budget r0771Packed 771 r0771Den 0 2708 1706 := @join r0771Packed 771 r0771Den 0 1536 1172 872 834 r0771S0N1536 r0771S1536N1172
theorem r0771 : (∑ j : Row, |coeff 771 j|) ≤ 8/10^11 :=
  close_row 771 (p:=r0771Packed) (d:=r0771Den) (b:=1706) r0771Bits r0771Scale (by decide) r0771S0N2708
#print axioms r0771
end HopfSpec.MixedReport.FrozenRows.RowBatch
