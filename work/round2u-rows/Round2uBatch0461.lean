import Round2uBatch0461P0
import Round2uBatch0461P1
import Round2uBatch0461P2
import Round2uBatch0461P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0461S0N1536 : Budget r0461Packed 461 r0461Den 0 1536 1821 := @join r0461Packed 461 r0461Den 0 768 768 559 1262 r0461Part0 r0461Part1
private theorem r0461S1536N1172 : Budget r0461Packed 461 r0461Den 1536 1172 1433 := @join r0461Packed 461 r0461Den 1536 768 404 1408 25 r0461Part2 r0461Part3
private theorem r0461S0N2708 : Budget r0461Packed 461 r0461Den 0 2708 3254 := @join r0461Packed 461 r0461Den 0 1536 1172 1821 1433 r0461S0N1536 r0461S1536N1172
theorem r0461 : (∑ j : Row, |coeff 461 j|) ≤ 8/10^11 :=
  close_row 461 (p:=r0461Packed) (d:=r0461Den) (b:=3254) r0461Bits r0461Scale (by decide) r0461S0N2708
#print axioms r0461
end HopfSpec.MixedReport.FrozenRows.RowBatch
