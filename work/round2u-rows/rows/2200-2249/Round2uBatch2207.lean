import Round2uBatch2207P0
import Round2uBatch2207P1
import Round2uBatch2207P2
import Round2uBatch2207P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2207S0N1536 : Budget r2207Packed 2207 r2207Den 0 1536 96 := @join r2207Packed 2207 r2207Den 0 768 768 48 48 r2207Part0 r2207Part1
private theorem r2207S1536N1172 : Budget r2207Packed 2207 r2207Den 1536 1172 142 := @join r2207Packed 2207 r2207Den 1536 768 404 117 25 r2207Part2 r2207Part3
private theorem r2207S0N2708 : Budget r2207Packed 2207 r2207Den 0 2708 238 := @join r2207Packed 2207 r2207Den 0 1536 1172 96 142 r2207S0N1536 r2207S1536N1172
theorem r2207 : (∑ j : Row, |coeff 2207 j|) ≤ 8/10^11 :=
  close_row 2207 (p:=r2207Packed) (d:=r2207Den) (b:=238) r2207Bits r2207Scale (by decide) r2207S0N2708
#print axioms r2207
end HopfSpec.MixedReport.FrozenRows.RowBatch
