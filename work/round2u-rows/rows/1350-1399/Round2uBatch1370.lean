import Round2uBatch1370P0
import Round2uBatch1370P1
import Round2uBatch1370P2
import Round2uBatch1370P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1370S0N1536 : Budget r1370Packed 1370 r1370Den 0 1536 620 := @join r1370Packed 1370 r1370Den 0 768 768 48 572 r1370Part0 r1370Part1
private theorem r1370S1536N1172 : Budget r1370Packed 1370 r1370Den 1536 1172 2406 := @join r1370Packed 1370 r1370Den 1536 768 404 2380 26 r1370Part2 r1370Part3
private theorem r1370S0N2708 : Budget r1370Packed 1370 r1370Den 0 2708 3026 := @join r1370Packed 1370 r1370Den 0 1536 1172 620 2406 r1370S0N1536 r1370S1536N1172
theorem r1370 : (∑ j : Row, |coeff 1370 j|) ≤ 8/10^11 :=
  close_row 1370 (p:=r1370Packed) (d:=r1370Den) (b:=3026) r1370Bits r1370Scale (by decide) r1370S0N2708
#print axioms r1370
end HopfSpec.MixedReport.FrozenRows.RowBatch
