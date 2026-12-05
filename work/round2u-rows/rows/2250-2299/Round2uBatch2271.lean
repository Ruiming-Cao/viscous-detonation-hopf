import Round2uBatch2271P0
import Round2uBatch2271P1
import Round2uBatch2271P2
import Round2uBatch2271P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2271S0N1536 : Budget r2271Packed 2271 r2271Den 0 1536 96 := @join r2271Packed 2271 r2271Den 0 768 768 48 48 r2271Part0 r2271Part1
private theorem r2271S1536N1172 : Budget r2271Packed 2271 r2271Den 1536 1172 161 := @join r2271Packed 2271 r2271Den 1536 768 404 111 50 r2271Part2 r2271Part3
private theorem r2271S0N2708 : Budget r2271Packed 2271 r2271Den 0 2708 257 := @join r2271Packed 2271 r2271Den 0 1536 1172 96 161 r2271S0N1536 r2271S1536N1172
theorem r2271 : (∑ j : Row, |coeff 2271 j|) ≤ 8/10^11 :=
  close_row 2271 (p:=r2271Packed) (d:=r2271Den) (b:=257) r2271Bits r2271Scale (by decide) r2271S0N2708
#print axioms r2271
end HopfSpec.MixedReport.FrozenRows.RowBatch
