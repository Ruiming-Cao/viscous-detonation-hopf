import Round2uBatch1919P0
import Round2uBatch1919P1
import Round2uBatch1919P2
import Round2uBatch1919P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1919S0N1536 : Budget r1919Packed 1919 r1919Den 0 1536 96 := @join r1919Packed 1919 r1919Den 0 768 768 48 48 r1919Part0 r1919Part1
private theorem r1919S1536N1172 : Budget r1919Packed 1919 r1919Den 1536 1172 433 := @join r1919Packed 1919 r1919Den 1536 768 404 408 25 r1919Part2 r1919Part3
private theorem r1919S0N2708 : Budget r1919Packed 1919 r1919Den 0 2708 529 := @join r1919Packed 1919 r1919Den 0 1536 1172 96 433 r1919S0N1536 r1919S1536N1172
theorem r1919 : (∑ j : Row, |coeff 1919 j|) ≤ 8/10^11 :=
  close_row 1919 (p:=r1919Packed) (d:=r1919Den) (b:=529) r1919Bits r1919Scale (by decide) r1919S0N2708
#print axioms r1919
end HopfSpec.MixedReport.FrozenRows.RowBatch
