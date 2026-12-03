import Round2uBatch0490P0
import Round2uBatch0490P1
import Round2uBatch0490P2
import Round2uBatch0490P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0490S0N1536 : Budget r0490Packed 490 r0490Den 0 1536 3231 := @join r0490Packed 490 r0490Den 0 768 768 880 2351 r0490Part0 r0490Part1
private theorem r0490S1536N1172 : Budget r0490Packed 490 r0490Den 1536 1172 2271 := @join r0490Packed 490 r0490Den 1536 768 404 2246 25 r0490Part2 r0490Part3
private theorem r0490S0N2708 : Budget r0490Packed 490 r0490Den 0 2708 5502 := @join r0490Packed 490 r0490Den 0 1536 1172 3231 2271 r0490S0N1536 r0490S1536N1172
theorem r0490 : (∑ j : Row, |coeff 490 j|) ≤ 8/10^11 :=
  close_row 490 (p:=r0490Packed) (d:=r0490Den) (b:=5502) r0490Bits r0490Scale (by decide) r0490S0N2708
#print axioms r0490
end HopfSpec.MixedReport.FrozenRows.RowBatch
