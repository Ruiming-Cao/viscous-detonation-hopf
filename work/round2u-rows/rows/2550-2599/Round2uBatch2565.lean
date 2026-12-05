import Round2uBatch2565P0
import Round2uBatch2565P1
import Round2uBatch2565P2
import Round2uBatch2565P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2565S0N1536 : Budget r2565Packed 2565 r2565Den 0 1536 96 := @join r2565Packed 2565 r2565Den 0 768 768 48 48 r2565Part0 r2565Part1
private theorem r2565S1536N1172 : Budget r2565Packed 2565 r2565Den 1536 1172 2836 := @join r2565Packed 2565 r2565Den 1536 768 404 48 2788 r2565Part2 r2565Part3
private theorem r2565S0N2708 : Budget r2565Packed 2565 r2565Den 0 2708 2932 := @join r2565Packed 2565 r2565Den 0 1536 1172 96 2836 r2565S0N1536 r2565S1536N1172
theorem r2565 : (∑ j : Row, |coeff 2565 j|) ≤ 8/10^11 :=
  close_row 2565 (p:=r2565Packed) (d:=r2565Den) (b:=2932) r2565Bits r2565Scale (by decide) r2565S0N2708
#print axioms r2565
end HopfSpec.MixedReport.FrozenRows.RowBatch
