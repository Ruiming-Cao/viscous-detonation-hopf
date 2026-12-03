import Round2uBatch0365P0
import Round2uBatch0365P1
import Round2uBatch0365P2
import Round2uBatch0365P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0365S0N1536 : Budget r0365Packed 365 r0365Den 0 1536 1950 := @join r0365Packed 365 r0365Den 0 768 768 706 1244 r0365Part0 r0365Part1
private theorem r0365S1536N1172 : Budget r0365Packed 365 r0365Den 1536 1172 1379 := @join r0365Packed 365 r0365Den 1536 768 404 1354 25 r0365Part2 r0365Part3
private theorem r0365S0N2708 : Budget r0365Packed 365 r0365Den 0 2708 3329 := @join r0365Packed 365 r0365Den 0 1536 1172 1950 1379 r0365S0N1536 r0365S1536N1172
theorem r0365 : (∑ j : Row, |coeff 365 j|) ≤ 8/10^11 :=
  close_row 365 (p:=r0365Packed) (d:=r0365Den) (b:=3329) r0365Bits r0365Scale (by decide) r0365S0N2708
#print axioms r0365
end HopfSpec.MixedReport.FrozenRows.RowBatch
