import Round2uBatch1610P0
import Round2uBatch1610P1
import Round2uBatch1610P2
import Round2uBatch1610P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1610S0N1536 : Budget r1610Packed 1610 r1610Den 0 1536 96 := @join r1610Packed 1610 r1610Den 0 768 768 48 48 r1610Part0 r1610Part1
private theorem r1610S1536N1172 : Budget r1610Packed 1610 r1610Den 1536 1172 2157 := @join r1610Packed 1610 r1610Den 1536 768 404 2131 26 r1610Part2 r1610Part3
private theorem r1610S0N2708 : Budget r1610Packed 1610 r1610Den 0 2708 2253 := @join r1610Packed 1610 r1610Den 0 1536 1172 96 2157 r1610S0N1536 r1610S1536N1172
theorem r1610 : (∑ j : Row, |coeff 1610 j|) ≤ 8/10^11 :=
  close_row 1610 (p:=r1610Packed) (d:=r1610Den) (b:=2253) r1610Bits r1610Scale (by decide) r1610S0N2708
#print axioms r1610
end HopfSpec.MixedReport.FrozenRows.RowBatch
