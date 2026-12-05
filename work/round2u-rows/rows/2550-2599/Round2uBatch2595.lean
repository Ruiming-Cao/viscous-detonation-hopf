import Round2uBatch2595P0
import Round2uBatch2595P1
import Round2uBatch2595P2
import Round2uBatch2595P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2595S0N1536 : Budget r2595Packed 2595 r2595Den 0 1536 96 := @join r2595Packed 2595 r2595Den 0 768 768 48 48 r2595Part0 r2595Part1
private theorem r2595S1536N1172 : Budget r2595Packed 2595 r2595Den 1536 1172 533 := @join r2595Packed 2595 r2595Den 1536 768 404 48 485 r2595Part2 r2595Part3
private theorem r2595S0N2708 : Budget r2595Packed 2595 r2595Den 0 2708 629 := @join r2595Packed 2595 r2595Den 0 1536 1172 96 533 r2595S0N1536 r2595S1536N1172
theorem r2595 : (∑ j : Row, |coeff 2595 j|) ≤ 8/10^11 :=
  close_row 2595 (p:=r2595Packed) (d:=r2595Den) (b:=629) r2595Bits r2595Scale (by decide) r2595S0N2708
#print axioms r2595
end HopfSpec.MixedReport.FrozenRows.RowBatch
