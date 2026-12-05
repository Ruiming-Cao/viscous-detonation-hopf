import Round2uBatch0856P0
import Round2uBatch0856P1
import Round2uBatch0856P2
import Round2uBatch0856P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0856S0N1536 : Budget r0856Packed 856 r0856Den 0 1536 551 := @join r0856Packed 856 r0856Den 0 768 768 48 503 r0856Part0 r0856Part1
private theorem r0856S1536N1172 : Budget r0856Packed 856 r0856Den 1536 1172 576 := @join r0856Packed 856 r0856Den 1536 768 404 551 25 r0856Part2 r0856Part3
private theorem r0856S0N2708 : Budget r0856Packed 856 r0856Den 0 2708 1127 := @join r0856Packed 856 r0856Den 0 1536 1172 551 576 r0856S0N1536 r0856S1536N1172
theorem r0856 : (∑ j : Row, |coeff 856 j|) ≤ 8/10^11 :=
  close_row 856 (p:=r0856Packed) (d:=r0856Den) (b:=1127) r0856Bits r0856Scale (by decide) r0856S0N2708
#print axioms r0856
end HopfSpec.MixedReport.FrozenRows.RowBatch
