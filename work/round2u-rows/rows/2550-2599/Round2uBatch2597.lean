import Round2uBatch2597P0
import Round2uBatch2597P1
import Round2uBatch2597P2
import Round2uBatch2597P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2597S0N1536 : Budget r2597Packed 2597 r2597Den 0 1536 96 := @join r2597Packed 2597 r2597Den 0 768 768 48 48 r2597Part0 r2597Part1
private theorem r2597S1536N1172 : Budget r2597Packed 2597 r2597Den 1536 1172 2162 := @join r2597Packed 2597 r2597Den 1536 768 404 48 2114 r2597Part2 r2597Part3
private theorem r2597S0N2708 : Budget r2597Packed 2597 r2597Den 0 2708 2258 := @join r2597Packed 2597 r2597Den 0 1536 1172 96 2162 r2597S0N1536 r2597S1536N1172
theorem r2597 : (∑ j : Row, |coeff 2597 j|) ≤ 8/10^11 :=
  close_row 2597 (p:=r2597Packed) (d:=r2597Den) (b:=2258) r2597Bits r2597Scale (by decide) r2597S0N2708
#print axioms r2597
end HopfSpec.MixedReport.FrozenRows.RowBatch
