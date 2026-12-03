import Round2uBatch0120P0
import Round2uBatch0120P1
import Round2uBatch0120P2
import Round2uBatch0120P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0120S0N1536 : Budget r0120Packed 120 r0120Den 0 1536 1047 := @join r0120Packed 120 r0120Den 0 768 768 469 578 r0120Part0 r0120Part1
private theorem r0120S1536N1172 : Budget r0120Packed 120 r0120Den 1536 1172 626 := @join r0120Packed 120 r0120Den 1536 768 404 601 25 r0120Part2 r0120Part3
private theorem r0120S0N2708 : Budget r0120Packed 120 r0120Den 0 2708 1673 := @join r0120Packed 120 r0120Den 0 1536 1172 1047 626 r0120S0N1536 r0120S1536N1172
theorem r0120 : (∑ j : Row, |coeff 120 j|) ≤ 8/10^11 :=
  close_row 120 (p:=r0120Packed) (d:=r0120Den) (b:=1673) r0120Bits r0120Scale (by decide) r0120S0N2708
#print axioms r0120
end HopfSpec.MixedReport.FrozenRows.RowBatch
