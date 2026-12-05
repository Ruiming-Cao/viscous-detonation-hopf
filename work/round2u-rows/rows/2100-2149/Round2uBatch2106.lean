import Round2uBatch2106P0
import Round2uBatch2106P1
import Round2uBatch2106P2
import Round2uBatch2106P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2106S0N1536 : Budget r2106Packed 2106 r2106Den 0 1536 96 := @join r2106Packed 2106 r2106Den 0 768 768 48 48 r2106Part0 r2106Part1
private theorem r2106S1536N1172 : Budget r2106Packed 2106 r2106Den 1536 1172 474 := @join r2106Packed 2106 r2106Den 1536 768 404 449 25 r2106Part2 r2106Part3
private theorem r2106S0N2708 : Budget r2106Packed 2106 r2106Den 0 2708 570 := @join r2106Packed 2106 r2106Den 0 1536 1172 96 474 r2106S0N1536 r2106S1536N1172
theorem r2106 : (∑ j : Row, |coeff 2106 j|) ≤ 8/10^11 :=
  close_row 2106 (p:=r2106Packed) (d:=r2106Den) (b:=570) r2106Bits r2106Scale (by decide) r2106S0N2708
#print axioms r2106
end HopfSpec.MixedReport.FrozenRows.RowBatch
