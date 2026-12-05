import Round2uBatch0833P0
import Round2uBatch0833P1
import Round2uBatch0833P2
import Round2uBatch0833P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0833S0N1536 : Budget r0833Packed 833 r0833Den 0 1536 1343 := @join r0833Packed 833 r0833Den 0 768 768 48 1295 r0833Part0 r0833Part1
private theorem r0833S1536N1172 : Budget r0833Packed 833 r0833Den 1536 1172 1458 := @join r0833Packed 833 r0833Den 1536 768 404 1433 25 r0833Part2 r0833Part3
private theorem r0833S0N2708 : Budget r0833Packed 833 r0833Den 0 2708 2801 := @join r0833Packed 833 r0833Den 0 1536 1172 1343 1458 r0833S0N1536 r0833S1536N1172
theorem r0833 : (∑ j : Row, |coeff 833 j|) ≤ 8/10^11 :=
  close_row 833 (p:=r0833Packed) (d:=r0833Den) (b:=2801) r0833Bits r0833Scale (by decide) r0833S0N2708
#print axioms r0833
end HopfSpec.MixedReport.FrozenRows.RowBatch
