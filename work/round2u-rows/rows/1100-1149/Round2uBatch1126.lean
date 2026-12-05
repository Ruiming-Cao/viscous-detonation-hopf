import Round2uBatch1126P0
import Round2uBatch1126P1
import Round2uBatch1126P2
import Round2uBatch1126P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1126S0N1536 : Budget r1126Packed 1126 r1126Den 0 1536 1392 := @join r1126Packed 1126 r1126Den 0 768 768 48 1344 r1126Part0 r1126Part1
private theorem r1126S1536N1172 : Budget r1126Packed 1126 r1126Den 1536 1172 2389 := @join r1126Packed 1126 r1126Den 1536 768 404 2362 27 r1126Part2 r1126Part3
private theorem r1126S0N2708 : Budget r1126Packed 1126 r1126Den 0 2708 3781 := @join r1126Packed 1126 r1126Den 0 1536 1172 1392 2389 r1126S0N1536 r1126S1536N1172
theorem r1126 : (∑ j : Row, |coeff 1126 j|) ≤ 8/10^11 :=
  close_row 1126 (p:=r1126Packed) (d:=r1126Den) (b:=3781) r1126Bits r1126Scale (by decide) r1126S0N2708
#print axioms r1126
end HopfSpec.MixedReport.FrozenRows.RowBatch
