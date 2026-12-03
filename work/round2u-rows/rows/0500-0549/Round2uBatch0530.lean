import Round2uBatch0530P0
import Round2uBatch0530P1
import Round2uBatch0530P2
import Round2uBatch0530P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0530S0N1536 : Budget r0530Packed 530 r0530Den 0 1536 3017 := @join r0530Packed 530 r0530Den 0 768 768 767 2250 r0530Part0 r0530Part1
private theorem r0530S1536N1172 : Budget r0530Packed 530 r0530Den 1536 1172 2347 := @join r0530Packed 530 r0530Den 1536 768 404 2320 27 r0530Part2 r0530Part3
private theorem r0530S0N2708 : Budget r0530Packed 530 r0530Den 0 2708 5364 := @join r0530Packed 530 r0530Den 0 1536 1172 3017 2347 r0530S0N1536 r0530S1536N1172
theorem r0530 : (∑ j : Row, |coeff 530 j|) ≤ 8/10^11 :=
  close_row 530 (p:=r0530Packed) (d:=r0530Den) (b:=5364) r0530Bits r0530Scale (by decide) r0530S0N2708
#print axioms r0530
end HopfSpec.MixedReport.FrozenRows.RowBatch
