import Round2uBatch0491P0
import Round2uBatch0491P1
import Round2uBatch0491P2
import Round2uBatch0491P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0491S0N1536 : Budget r0491Packed 491 r0491Den 0 1536 1106 := @join r0491Packed 491 r0491Den 0 768 768 336 770 r0491Part0 r0491Part1
private theorem r0491S1536N1172 : Budget r0491Packed 491 r0491Den 1536 1172 768 := @join r0491Packed 491 r0491Den 1536 768 404 743 25 r0491Part2 r0491Part3
private theorem r0491S0N2708 : Budget r0491Packed 491 r0491Den 0 2708 1874 := @join r0491Packed 491 r0491Den 0 1536 1172 1106 768 r0491S0N1536 r0491S1536N1172
theorem r0491 : (∑ j : Row, |coeff 491 j|) ≤ 8/10^11 :=
  close_row 491 (p:=r0491Packed) (d:=r0491Den) (b:=1874) r0491Bits r0491Scale (by decide) r0491S0N2708
#print axioms r0491
end HopfSpec.MixedReport.FrozenRows.RowBatch
