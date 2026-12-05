import Round2uBatch1461P0
import Round2uBatch1461P1
import Round2uBatch1461P2
import Round2uBatch1461P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1461S0N1536 : Budget r1461Packed 1461 r1461Den 0 1536 263 := @join r1461Packed 1461 r1461Den 0 768 768 48 215 r1461Part0 r1461Part1
private theorem r1461S1536N1172 : Budget r1461Packed 1461 r1461Den 1536 1172 1386 := @join r1461Packed 1461 r1461Den 1536 768 404 1361 25 r1461Part2 r1461Part3
private theorem r1461S0N2708 : Budget r1461Packed 1461 r1461Den 0 2708 1649 := @join r1461Packed 1461 r1461Den 0 1536 1172 263 1386 r1461S0N1536 r1461S1536N1172
theorem r1461 : (∑ j : Row, |coeff 1461 j|) ≤ 8/10^11 :=
  close_row 1461 (p:=r1461Packed) (d:=r1461Den) (b:=1649) r1461Bits r1461Scale (by decide) r1461S0N2708
#print axioms r1461
end HopfSpec.MixedReport.FrozenRows.RowBatch
