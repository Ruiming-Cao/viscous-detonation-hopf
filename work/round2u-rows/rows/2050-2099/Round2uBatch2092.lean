import Round2uBatch2092P0
import Round2uBatch2092P1
import Round2uBatch2092P2
import Round2uBatch2092P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2092S0N1536 : Budget r2092Packed 2092 r2092Den 0 1536 96 := @join r2092Packed 2092 r2092Den 0 768 768 48 48 r2092Part0 r2092Part1
private theorem r2092S1536N1172 : Budget r2092Packed 2092 r2092Den 1536 1172 163 := @join r2092Packed 2092 r2092Den 1536 768 404 138 25 r2092Part2 r2092Part3
private theorem r2092S0N2708 : Budget r2092Packed 2092 r2092Den 0 2708 259 := @join r2092Packed 2092 r2092Den 0 1536 1172 96 163 r2092S0N1536 r2092S1536N1172
theorem r2092 : (∑ j : Row, |coeff 2092 j|) ≤ 8/10^11 :=
  close_row 2092 (p:=r2092Packed) (d:=r2092Den) (b:=259) r2092Bits r2092Scale (by decide) r2092S0N2708
#print axioms r2092
end HopfSpec.MixedReport.FrozenRows.RowBatch
