import Round2uBatch0331P0
import Round2uBatch0331P1
import Round2uBatch0331P2
import Round2uBatch0331P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0331S0N1536 : Budget r0331Packed 331 r0331Den 0 1536 1201 := @join r0331Packed 331 r0331Den 0 768 768 480 721 r0331Part0 r0331Part1
private theorem r0331S1536N1172 : Budget r0331Packed 331 r0331Den 1536 1172 769 := @join r0331Packed 331 r0331Den 1536 768 404 744 25 r0331Part2 r0331Part3
private theorem r0331S0N2708 : Budget r0331Packed 331 r0331Den 0 2708 1970 := @join r0331Packed 331 r0331Den 0 1536 1172 1201 769 r0331S0N1536 r0331S1536N1172
theorem r0331 : (∑ j : Row, |coeff 331 j|) ≤ 8/10^11 :=
  close_row 331 (p:=r0331Packed) (d:=r0331Den) (b:=1970) r0331Bits r0331Scale (by decide) r0331S0N2708
#print axioms r0331
end HopfSpec.MixedReport.FrozenRows.RowBatch
