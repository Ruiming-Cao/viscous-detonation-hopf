import Round2uBatch0093P0
import Round2uBatch0093P1
import Round2uBatch0093P2
import Round2uBatch0093P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0093S0N1536 : Budget r0093Packed 93 r0093Den 0 1536 2469 := @join r0093Packed 93 r0093Den 0 768 768 1123 1346 r0093Part0 r0093Part1
private theorem r0093S1536N1172 : Budget r0093Packed 93 r0093Den 1536 1172 1432 := @join r0093Packed 93 r0093Den 1536 768 404 1407 25 r0093Part2 r0093Part3
private theorem r0093S0N2708 : Budget r0093Packed 93 r0093Den 0 2708 3901 := @join r0093Packed 93 r0093Den 0 1536 1172 2469 1432 r0093S0N1536 r0093S1536N1172
theorem r0093 : (∑ j : Row, |coeff 93 j|) ≤ 8/10^11 :=
  close_row 93 (p:=r0093Packed) (d:=r0093Den) (b:=3901) r0093Bits r0093Scale (by decide) r0093S0N2708
#print axioms r0093
end HopfSpec.MixedReport.FrozenRows.RowBatch
