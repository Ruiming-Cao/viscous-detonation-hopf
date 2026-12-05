import Round2uBatch2606P0
import Round2uBatch2606P1
import Round2uBatch2606P2
import Round2uBatch2606P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2606S0N1536 : Budget r2606Packed 2606 r2606Den 0 1536 96 := @join r2606Packed 2606 r2606Den 0 768 768 48 48 r2606Part0 r2606Part1
private theorem r2606S1536N1172 : Budget r2606Packed 2606 r2606Den 1536 1172 4202 := @join r2606Packed 2606 r2606Den 1536 768 404 48 4154 r2606Part2 r2606Part3
private theorem r2606S0N2708 : Budget r2606Packed 2606 r2606Den 0 2708 4298 := @join r2606Packed 2606 r2606Den 0 1536 1172 96 4202 r2606S0N1536 r2606S1536N1172
theorem r2606 : (∑ j : Row, |coeff 2606 j|) ≤ 8/10^11 :=
  close_row 2606 (p:=r2606Packed) (d:=r2606Den) (b:=4298) r2606Bits r2606Scale (by decide) r2606S0N2708
#print axioms r2606
end HopfSpec.MixedReport.FrozenRows.RowBatch
