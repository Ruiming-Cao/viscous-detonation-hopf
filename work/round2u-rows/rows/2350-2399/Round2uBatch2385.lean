import Round2uBatch2385P0
import Round2uBatch2385P1
import Round2uBatch2385P2
import Round2uBatch2385P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2385S0N1536 : Budget r2385Packed 2385 r2385Den 0 1536 96 := @join r2385Packed 2385 r2385Den 0 768 768 48 48 r2385Part0 r2385Part1
private theorem r2385S1536N1172 : Budget r2385Packed 2385 r2385Den 1536 1172 800 := @join r2385Packed 2385 r2385Den 1536 768 404 48 752 r2385Part2 r2385Part3
private theorem r2385S0N2708 : Budget r2385Packed 2385 r2385Den 0 2708 896 := @join r2385Packed 2385 r2385Den 0 1536 1172 96 800 r2385S0N1536 r2385S1536N1172
theorem r2385 : (∑ j : Row, |coeff 2385 j|) ≤ 8/10^11 :=
  close_row 2385 (p:=r2385Packed) (d:=r2385Den) (b:=896) r2385Bits r2385Scale (by decide) r2385S0N2708
#print axioms r2385
end HopfSpec.MixedReport.FrozenRows.RowBatch
