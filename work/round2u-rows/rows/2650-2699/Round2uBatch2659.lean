import Round2uBatch2659P0
import Round2uBatch2659P1
import Round2uBatch2659P2
import Round2uBatch2659P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2659S0N1536 : Budget r2659Packed 2659 r2659Den 0 1536 96 := @join r2659Packed 2659 r2659Den 0 768 768 48 48 r2659Part0 r2659Part1
private theorem r2659S1536N1172 : Budget r2659Packed 2659 r2659Den 1536 1172 1073 := @join r2659Packed 2659 r2659Den 1536 768 404 48 1025 r2659Part2 r2659Part3
private theorem r2659S0N2708 : Budget r2659Packed 2659 r2659Den 0 2708 1169 := @join r2659Packed 2659 r2659Den 0 1536 1172 96 1073 r2659S0N1536 r2659S1536N1172
theorem r2659 : (∑ j : Row, |coeff 2659 j|) ≤ 8/10^11 :=
  close_row 2659 (p:=r2659Packed) (d:=r2659Den) (b:=1169) r2659Bits r2659Scale (by decide) r2659S0N2708
#print axioms r2659
end HopfSpec.MixedReport.FrozenRows.RowBatch
