import Round2uBatch2529P0
import Round2uBatch2529P1
import Round2uBatch2529P2
import Round2uBatch2529P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2529S0N1536 : Budget r2529Packed 2529 r2529Den 0 1536 96 := @join r2529Packed 2529 r2529Den 0 768 768 48 48 r2529Part0 r2529Part1
private theorem r2529S1536N1172 : Budget r2529Packed 2529 r2529Den 1536 1172 3836 := @join r2529Packed 2529 r2529Den 1536 768 404 48 3788 r2529Part2 r2529Part3
private theorem r2529S0N2708 : Budget r2529Packed 2529 r2529Den 0 2708 3932 := @join r2529Packed 2529 r2529Den 0 1536 1172 96 3836 r2529S0N1536 r2529S1536N1172
theorem r2529 : (∑ j : Row, |coeff 2529 j|) ≤ 8/10^11 :=
  close_row 2529 (p:=r2529Packed) (d:=r2529Den) (b:=3932) r2529Bits r2529Scale (by decide) r2529S0N2708
#print axioms r2529
end HopfSpec.MixedReport.FrozenRows.RowBatch
