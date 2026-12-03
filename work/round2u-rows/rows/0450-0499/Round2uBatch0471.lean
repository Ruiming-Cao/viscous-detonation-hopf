import Round2uBatch0471P0
import Round2uBatch0471P1
import Round2uBatch0471P2
import Round2uBatch0471P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0471S0N1536 : Budget r0471Packed 471 r0471Den 0 1536 1122 := @join r0471Packed 471 r0471Den 0 768 768 359 763 r0471Part0 r0471Part1
private theorem r0471S1536N1172 : Budget r0471Packed 471 r0471Den 1536 1172 818 := @join r0471Packed 471 r0471Den 1536 768 404 793 25 r0471Part2 r0471Part3
private theorem r0471S0N2708 : Budget r0471Packed 471 r0471Den 0 2708 1940 := @join r0471Packed 471 r0471Den 0 1536 1172 1122 818 r0471S0N1536 r0471S1536N1172
theorem r0471 : (∑ j : Row, |coeff 471 j|) ≤ 8/10^11 :=
  close_row 471 (p:=r0471Packed) (d:=r0471Den) (b:=1940) r0471Bits r0471Scale (by decide) r0471S0N2708
#print axioms r0471
end HopfSpec.MixedReport.FrozenRows.RowBatch
