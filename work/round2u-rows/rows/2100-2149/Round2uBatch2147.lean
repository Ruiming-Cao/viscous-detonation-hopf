import Round2uBatch2147P0
import Round2uBatch2147P1
import Round2uBatch2147P2
import Round2uBatch2147P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2147S0N1536 : Budget r2147Packed 2147 r2147Den 0 1536 96 := @join r2147Packed 2147 r2147Den 0 768 768 48 48 r2147Part0 r2147Part1
private theorem r2147S1536N1172 : Budget r2147Packed 2147 r2147Den 1536 1172 154 := @join r2147Packed 2147 r2147Den 1536 768 404 129 25 r2147Part2 r2147Part3
private theorem r2147S0N2708 : Budget r2147Packed 2147 r2147Den 0 2708 250 := @join r2147Packed 2147 r2147Den 0 1536 1172 96 154 r2147S0N1536 r2147S1536N1172
theorem r2147 : (∑ j : Row, |coeff 2147 j|) ≤ 8/10^11 :=
  close_row 2147 (p:=r2147Packed) (d:=r2147Den) (b:=250) r2147Bits r2147Scale (by decide) r2147S0N2708
#print axioms r2147
end HopfSpec.MixedReport.FrozenRows.RowBatch
