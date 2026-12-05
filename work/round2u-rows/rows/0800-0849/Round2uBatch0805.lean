import Round2uBatch0805P0
import Round2uBatch0805P1
import Round2uBatch0805P2
import Round2uBatch0805P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0805S0N1536 : Budget r0805Packed 805 r0805Den 0 1536 1318 := @join r0805Packed 805 r0805Den 0 768 768 48 1270 r0805Part0 r0805Part1
private theorem r0805S1536N1172 : Budget r0805Packed 805 r0805Den 1536 1172 1457 := @join r0805Packed 805 r0805Den 1536 768 404 1432 25 r0805Part2 r0805Part3
private theorem r0805S0N2708 : Budget r0805Packed 805 r0805Den 0 2708 2775 := @join r0805Packed 805 r0805Den 0 1536 1172 1318 1457 r0805S0N1536 r0805S1536N1172
theorem r0805 : (∑ j : Row, |coeff 805 j|) ≤ 8/10^11 :=
  close_row 805 (p:=r0805Packed) (d:=r0805Den) (b:=2775) r0805Bits r0805Scale (by decide) r0805S0N2708
#print axioms r0805
end HopfSpec.MixedReport.FrozenRows.RowBatch
