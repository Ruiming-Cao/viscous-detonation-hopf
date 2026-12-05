import Round2uBatch2571P0
import Round2uBatch2571P1
import Round2uBatch2571P2
import Round2uBatch2571P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2571S0N1536 : Budget r2571Packed 2571 r2571Den 0 1536 96 := @join r2571Packed 2571 r2571Den 0 768 768 48 48 r2571Part0 r2571Part1
private theorem r2571S1536N1172 : Budget r2571Packed 2571 r2571Den 1536 1172 490 := @join r2571Packed 2571 r2571Den 1536 768 404 48 442 r2571Part2 r2571Part3
private theorem r2571S0N2708 : Budget r2571Packed 2571 r2571Den 0 2708 586 := @join r2571Packed 2571 r2571Den 0 1536 1172 96 490 r2571S0N1536 r2571S1536N1172
theorem r2571 : (∑ j : Row, |coeff 2571 j|) ≤ 8/10^11 :=
  close_row 2571 (p:=r2571Packed) (d:=r2571Den) (b:=586) r2571Bits r2571Scale (by decide) r2571S0N2708
#print axioms r2571
end HopfSpec.MixedReport.FrozenRows.RowBatch
