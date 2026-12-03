import Round2uBatch0019P0
import Round2uBatch0019P1
import Round2uBatch0019P2
import Round2uBatch0019P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0019S0N1536 : Budget r0019Packed 19 r0019Den 0 1536 1508 := @join r0019Packed 19 r0019Den 0 768 768 749 759 r0019Part0 r0019Part1
private theorem r0019S1536N1172 : Budget r0019Packed 19 r0019Den 1536 1172 761 := @join r0019Packed 19 r0019Den 1536 768 404 736 25 r0019Part2 r0019Part3
private theorem r0019S0N2708 : Budget r0019Packed 19 r0019Den 0 2708 2269 := @join r0019Packed 19 r0019Den 0 1536 1172 1508 761 r0019S0N1536 r0019S1536N1172
theorem r0019 : (∑ j : Row, |coeff 19 j|) ≤ 8/10^11 :=
  close_row 19 (p:=r0019Packed) (d:=r0019Den) (b:=2269) r0019Bits r0019Scale (by decide) r0019S0N2708
#print axioms r0019
end HopfSpec.MixedReport.FrozenRows.RowBatch
