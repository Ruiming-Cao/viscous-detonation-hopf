import Round2uBatch0126P0
import Round2uBatch0126P1
import Round2uBatch0126P2
import Round2uBatch0126P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0126S0N1536 : Budget r0126Packed 126 r0126Den 0 1536 4227 := @join r0126Packed 126 r0126Den 0 768 768 1953 2274 r0126Part0 r0126Part1
private theorem r0126S1536N1172 : Budget r0126Packed 126 r0126Den 1536 1172 2334 := @join r0126Packed 126 r0126Den 1536 768 404 2309 25 r0126Part2 r0126Part3
private theorem r0126S0N2708 : Budget r0126Packed 126 r0126Den 0 2708 6561 := @join r0126Packed 126 r0126Den 0 1536 1172 4227 2334 r0126S0N1536 r0126S1536N1172
theorem r0126 : (∑ j : Row, |coeff 126 j|) ≤ 8/10^11 :=
  close_row 126 (p:=r0126Packed) (d:=r0126Den) (b:=6561) r0126Bits r0126Scale (by decide) r0126S0N2708
#print axioms r0126
end HopfSpec.MixedReport.FrozenRows.RowBatch
