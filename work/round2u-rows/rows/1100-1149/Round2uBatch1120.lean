import Round2uBatch1120P0
import Round2uBatch1120P1
import Round2uBatch1120P2
import Round2uBatch1120P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1120S0N1536 : Budget r1120Packed 1120 r1120Den 0 1536 440 := @join r1120Packed 1120 r1120Den 0 768 768 48 392 r1120Part0 r1120Part1
private theorem r1120S1536N1172 : Budget r1120Packed 1120 r1120Den 1536 1172 586 := @join r1120Packed 1120 r1120Den 1536 768 404 561 25 r1120Part2 r1120Part3
private theorem r1120S0N2708 : Budget r1120Packed 1120 r1120Den 0 2708 1026 := @join r1120Packed 1120 r1120Den 0 1536 1172 440 586 r1120S0N1536 r1120S1536N1172
theorem r1120 : (∑ j : Row, |coeff 1120 j|) ≤ 8/10^11 :=
  close_row 1120 (p:=r1120Packed) (d:=r1120Den) (b:=1026) r1120Bits r1120Scale (by decide) r1120S0N2708
#print axioms r1120
end HopfSpec.MixedReport.FrozenRows.RowBatch
