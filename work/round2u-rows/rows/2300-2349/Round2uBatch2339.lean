import Round2uBatch2339P0
import Round2uBatch2339P1
import Round2uBatch2339P2
import Round2uBatch2339P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2339S0N1536 : Budget r2339Packed 2339 r2339Den 0 1536 96 := @join r2339Packed 2339 r2339Den 0 768 768 48 48 r2339Part0 r2339Part1
private theorem r2339S1536N1172 : Budget r2339Packed 2339 r2339Den 1536 1172 247 := @join r2339Packed 2339 r2339Den 1536 768 404 49 198 r2339Part2 r2339Part3
private theorem r2339S0N2708 : Budget r2339Packed 2339 r2339Den 0 2708 343 := @join r2339Packed 2339 r2339Den 0 1536 1172 96 247 r2339S0N1536 r2339S1536N1172
theorem r2339 : (∑ j : Row, |coeff 2339 j|) ≤ 8/10^11 :=
  close_row 2339 (p:=r2339Packed) (d:=r2339Den) (b:=343) r2339Bits r2339Scale (by decide) r2339S0N2708
#print axioms r2339
end HopfSpec.MixedReport.FrozenRows.RowBatch
