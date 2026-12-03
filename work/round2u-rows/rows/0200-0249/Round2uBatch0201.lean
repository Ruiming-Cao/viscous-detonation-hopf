import Round2uBatch0201P0
import Round2uBatch0201P1
import Round2uBatch0201P2
import Round2uBatch0201P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0201S0N1536 : Budget r0201Packed 201 r0201Den 0 1536 2299 := @join r0201Packed 201 r0201Den 0 768 768 963 1336 r0201Part0 r0201Part1
private theorem r0201S1536N1172 : Budget r0201Packed 201 r0201Den 1536 1172 1300 := @join r0201Packed 201 r0201Den 1536 768 404 1275 25 r0201Part2 r0201Part3
private theorem r0201S0N2708 : Budget r0201Packed 201 r0201Den 0 2708 3599 := @join r0201Packed 201 r0201Den 0 1536 1172 2299 1300 r0201S0N1536 r0201S1536N1172
theorem r0201 : (∑ j : Row, |coeff 201 j|) ≤ 8/10^11 :=
  close_row 201 (p:=r0201Packed) (d:=r0201Den) (b:=3599) r0201Bits r0201Scale (by decide) r0201S0N2708
#print axioms r0201
end HopfSpec.MixedReport.FrozenRows.RowBatch
