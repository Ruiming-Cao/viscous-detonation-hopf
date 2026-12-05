import Round2uBatch0792P0
import Round2uBatch0792P1
import Round2uBatch0792P2
import Round2uBatch0792P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0792S0N1536 : Budget r0792Packed 792 r0792Den 0 1536 609 := @join r0792Packed 792 r0792Den 0 768 768 48 561 r0792Part0 r0792Part1
private theorem r0792S1536N1172 : Budget r0792Packed 792 r0792Den 1536 1172 574 := @join r0792Packed 792 r0792Den 1536 768 404 549 25 r0792Part2 r0792Part3
private theorem r0792S0N2708 : Budget r0792Packed 792 r0792Den 0 2708 1183 := @join r0792Packed 792 r0792Den 0 1536 1172 609 574 r0792S0N1536 r0792S1536N1172
theorem r0792 : (∑ j : Row, |coeff 792 j|) ≤ 8/10^11 :=
  close_row 792 (p:=r0792Packed) (d:=r0792Den) (b:=1183) r0792Bits r0792Scale (by decide) r0792S0N2708
#print axioms r0792
end HopfSpec.MixedReport.FrozenRows.RowBatch
