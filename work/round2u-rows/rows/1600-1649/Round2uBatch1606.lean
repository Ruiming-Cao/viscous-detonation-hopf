import Round2uBatch1606P0
import Round2uBatch1606P1
import Round2uBatch1606P2
import Round2uBatch1606P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1606S0N1536 : Budget r1606Packed 1606 r1606Den 0 1536 96 := @join r1606Packed 1606 r1606Den 0 768 768 48 48 r1606Part0 r1606Part1
private theorem r1606S1536N1172 : Budget r1606Packed 1606 r1606Den 1536 1172 2176 := @join r1606Packed 1606 r1606Den 1536 768 404 2151 25 r1606Part2 r1606Part3
private theorem r1606S0N2708 : Budget r1606Packed 1606 r1606Den 0 2708 2272 := @join r1606Packed 1606 r1606Den 0 1536 1172 96 2176 r1606S0N1536 r1606S1536N1172
theorem r1606 : (∑ j : Row, |coeff 1606 j|) ≤ 8/10^11 :=
  close_row 1606 (p:=r1606Packed) (d:=r1606Den) (b:=2272) r1606Bits r1606Scale (by decide) r1606S0N2708
#print axioms r1606
end HopfSpec.MixedReport.FrozenRows.RowBatch
