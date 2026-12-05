import Round2uBatch1125P0
import Round2uBatch1125P1
import Round2uBatch1125P2
import Round2uBatch1125P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1125S0N1536 : Budget r1125Packed 1125 r1125Den 0 1536 832 := @join r1125Packed 1125 r1125Den 0 768 768 48 784 r1125Part0 r1125Part1
private theorem r1125S1536N1172 : Budget r1125Packed 1125 r1125Den 1536 1172 1325 := @join r1125Packed 1125 r1125Den 1536 768 404 1300 25 r1125Part2 r1125Part3
private theorem r1125S0N2708 : Budget r1125Packed 1125 r1125Den 0 2708 2157 := @join r1125Packed 1125 r1125Den 0 1536 1172 832 1325 r1125S0N1536 r1125S1536N1172
theorem r1125 : (∑ j : Row, |coeff 1125 j|) ≤ 8/10^11 :=
  close_row 1125 (p:=r1125Packed) (d:=r1125Den) (b:=2157) r1125Bits r1125Scale (by decide) r1125S0N2708
#print axioms r1125
end HopfSpec.MixedReport.FrozenRows.RowBatch
