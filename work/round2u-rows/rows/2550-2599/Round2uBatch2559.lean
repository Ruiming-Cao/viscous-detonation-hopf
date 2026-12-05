import Round2uBatch2559P0
import Round2uBatch2559P1
import Round2uBatch2559P2
import Round2uBatch2559P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2559S0N1536 : Budget r2559Packed 2559 r2559Den 0 1536 96 := @join r2559Packed 2559 r2559Den 0 768 768 48 48 r2559Part0 r2559Part1
private theorem r2559S1536N1172 : Budget r2559Packed 2559 r2559Den 1536 1172 606 := @join r2559Packed 2559 r2559Den 1536 768 404 48 558 r2559Part2 r2559Part3
private theorem r2559S0N2708 : Budget r2559Packed 2559 r2559Den 0 2708 702 := @join r2559Packed 2559 r2559Den 0 1536 1172 96 606 r2559S0N1536 r2559S1536N1172
theorem r2559 : (∑ j : Row, |coeff 2559 j|) ≤ 8/10^11 :=
  close_row 2559 (p:=r2559Packed) (d:=r2559Den) (b:=702) r2559Bits r2559Scale (by decide) r2559S0N2708
#print axioms r2559
end HopfSpec.MixedReport.FrozenRows.RowBatch
