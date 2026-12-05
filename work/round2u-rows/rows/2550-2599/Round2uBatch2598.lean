import Round2uBatch2598P0
import Round2uBatch2598P1
import Round2uBatch2598P2
import Round2uBatch2598P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2598S0N1536 : Budget r2598Packed 2598 r2598Den 0 1536 96 := @join r2598Packed 2598 r2598Den 0 768 768 48 48 r2598Part0 r2598Part1
private theorem r2598S1536N1172 : Budget r2598Packed 2598 r2598Den 1536 1172 3836 := @join r2598Packed 2598 r2598Den 1536 768 404 48 3788 r2598Part2 r2598Part3
private theorem r2598S0N2708 : Budget r2598Packed 2598 r2598Den 0 2708 3932 := @join r2598Packed 2598 r2598Den 0 1536 1172 96 3836 r2598S0N1536 r2598S1536N1172
theorem r2598 : (∑ j : Row, |coeff 2598 j|) ≤ 8/10^11 :=
  close_row 2598 (p:=r2598Packed) (d:=r2598Den) (b:=3932) r2598Bits r2598Scale (by decide) r2598S0N2708
#print axioms r2598
end HopfSpec.MixedReport.FrozenRows.RowBatch
