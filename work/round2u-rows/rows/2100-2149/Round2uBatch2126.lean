import Round2uBatch2126P0
import Round2uBatch2126P1
import Round2uBatch2126P2
import Round2uBatch2126P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2126S0N1536 : Budget r2126Packed 2126 r2126Den 0 1536 96 := @join r2126Packed 2126 r2126Den 0 768 768 48 48 r2126Part0 r2126Part1
private theorem r2126S1536N1172 : Budget r2126Packed 2126 r2126Den 1536 1172 321 := @join r2126Packed 2126 r2126Den 1536 768 404 295 26 r2126Part2 r2126Part3
private theorem r2126S0N2708 : Budget r2126Packed 2126 r2126Den 0 2708 417 := @join r2126Packed 2126 r2126Den 0 1536 1172 96 321 r2126S0N1536 r2126S1536N1172
theorem r2126 : (∑ j : Row, |coeff 2126 j|) ≤ 8/10^11 :=
  close_row 2126 (p:=r2126Packed) (d:=r2126Den) (b:=417) r2126Bits r2126Scale (by decide) r2126S0N2708
#print axioms r2126
end HopfSpec.MixedReport.FrozenRows.RowBatch
