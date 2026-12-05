import Round2uBatch1792P0
import Round2uBatch1792P1
import Round2uBatch1792P2
import Round2uBatch1792P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1792S0N1536 : Budget r1792Packed 1792 r1792Den 0 1536 96 := @join r1792Packed 1792 r1792Den 0 768 768 48 48 r1792Part0 r1792Part1
private theorem r1792S1536N1172 : Budget r1792Packed 1792 r1792Den 1536 1172 360 := @join r1792Packed 1792 r1792Den 1536 768 404 335 25 r1792Part2 r1792Part3
private theorem r1792S0N2708 : Budget r1792Packed 1792 r1792Den 0 2708 456 := @join r1792Packed 1792 r1792Den 0 1536 1172 96 360 r1792S0N1536 r1792S1536N1172
theorem r1792 : (∑ j : Row, |coeff 1792 j|) ≤ 8/10^11 :=
  close_row 1792 (p:=r1792Packed) (d:=r1792Den) (b:=456) r1792Bits r1792Scale (by decide) r1792S0N2708
#print axioms r1792
end HopfSpec.MixedReport.FrozenRows.RowBatch
