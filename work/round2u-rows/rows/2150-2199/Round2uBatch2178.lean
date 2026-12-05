import Round2uBatch2178P0
import Round2uBatch2178P1
import Round2uBatch2178P2
import Round2uBatch2178P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2178S0N1536 : Budget r2178Packed 2178 r2178Den 0 1536 96 := @join r2178Packed 2178 r2178Den 0 768 768 48 48 r2178Part0 r2178Part1
private theorem r2178S1536N1172 : Budget r2178Packed 2178 r2178Den 1536 1172 241 := @join r2178Packed 2178 r2178Den 1536 768 404 214 27 r2178Part2 r2178Part3
private theorem r2178S0N2708 : Budget r2178Packed 2178 r2178Den 0 2708 337 := @join r2178Packed 2178 r2178Den 0 1536 1172 96 241 r2178S0N1536 r2178S1536N1172
theorem r2178 : (∑ j : Row, |coeff 2178 j|) ≤ 8/10^11 :=
  close_row 2178 (p:=r2178Packed) (d:=r2178Den) (b:=337) r2178Bits r2178Scale (by decide) r2178S0N2708
#print axioms r2178
end HopfSpec.MixedReport.FrozenRows.RowBatch
