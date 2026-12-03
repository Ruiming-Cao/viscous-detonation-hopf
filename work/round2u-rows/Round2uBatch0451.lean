import Round2uBatch0451P0
import Round2uBatch0451P1
import Round2uBatch0451P2
import Round2uBatch0451P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0451S0N1536 : Budget r0451Packed 451 r0451Den 0 1536 1107 := @join r0451Packed 451 r0451Den 0 768 768 377 730 r0451Part0 r0451Part1
private theorem r0451S1536N1172 : Budget r0451Packed 451 r0451Den 1536 1172 850 := @join r0451Packed 451 r0451Den 1536 768 404 825 25 r0451Part2 r0451Part3
private theorem r0451S0N2708 : Budget r0451Packed 451 r0451Den 0 2708 1957 := @join r0451Packed 451 r0451Den 0 1536 1172 1107 850 r0451S0N1536 r0451S1536N1172
theorem r0451 : (∑ j : Row, |coeff 451 j|) ≤ 8/10^11 :=
  close_row 451 (p:=r0451Packed) (d:=r0451Den) (b:=1957) r0451Bits r0451Scale (by decide) r0451S0N2708
#print axioms r0451
end HopfSpec.MixedReport.FrozenRows.RowBatch
