import Round2uBatch0606P0
import Round2uBatch0606P1
import Round2uBatch0606P2
import Round2uBatch0606P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0606S0N1536 : Budget r0606Packed 606 r0606Den 0 1536 2908 := @join r0606Packed 606 r0606Den 0 768 768 560 2348 r0606Part0 r0606Part1
private theorem r0606S1536N1172 : Budget r0606Packed 606 r0606Den 1536 1172 2388 := @join r0606Packed 606 r0606Den 1536 768 404 2363 25 r0606Part2 r0606Part3
private theorem r0606S0N2708 : Budget r0606Packed 606 r0606Den 0 2708 5296 := @join r0606Packed 606 r0606Den 0 1536 1172 2908 2388 r0606S0N1536 r0606S1536N1172
theorem r0606 : (∑ j : Row, |coeff 606 j|) ≤ 8/10^11 :=
  close_row 606 (p:=r0606Packed) (d:=r0606Den) (b:=5296) r0606Bits r0606Scale (by decide) r0606S0N2708
#print axioms r0606
end HopfSpec.MixedReport.FrozenRows.RowBatch
