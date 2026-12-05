import Round2uBatch2370P0
import Round2uBatch2370P1
import Round2uBatch2370P2
import Round2uBatch2370P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2370S0N1536 : Budget r2370Packed 2370 r2370Den 0 1536 96 := @join r2370Packed 2370 r2370Den 0 768 768 48 48 r2370Part0 r2370Part1
private theorem r2370S1536N1172 : Budget r2370Packed 2370 r2370Den 1536 1172 964 := @join r2370Packed 2370 r2370Den 1536 768 404 48 916 r2370Part2 r2370Part3
private theorem r2370S0N2708 : Budget r2370Packed 2370 r2370Den 0 2708 1060 := @join r2370Packed 2370 r2370Den 0 1536 1172 96 964 r2370S0N1536 r2370S1536N1172
theorem r2370 : (∑ j : Row, |coeff 2370 j|) ≤ 8/10^11 :=
  close_row 2370 (p:=r2370Packed) (d:=r2370Den) (b:=1060) r2370Bits r2370Scale (by decide) r2370S0N2708
#print axioms r2370
end HopfSpec.MixedReport.FrozenRows.RowBatch
