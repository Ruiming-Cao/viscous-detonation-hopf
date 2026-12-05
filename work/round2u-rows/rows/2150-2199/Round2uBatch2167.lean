import Round2uBatch2167P0
import Round2uBatch2167P1
import Round2uBatch2167P2
import Round2uBatch2167P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2167S0N1536 : Budget r2167Packed 2167 r2167Den 0 1536 96 := @join r2167Packed 2167 r2167Den 0 768 768 48 48 r2167Part0 r2167Part1
private theorem r2167S1536N1172 : Budget r2167Packed 2167 r2167Den 1536 1172 143 := @join r2167Packed 2167 r2167Den 1536 768 404 118 25 r2167Part2 r2167Part3
private theorem r2167S0N2708 : Budget r2167Packed 2167 r2167Den 0 2708 239 := @join r2167Packed 2167 r2167Den 0 1536 1172 96 143 r2167S0N1536 r2167S1536N1172
theorem r2167 : (∑ j : Row, |coeff 2167 j|) ≤ 8/10^11 :=
  close_row 2167 (p:=r2167Packed) (d:=r2167Den) (b:=239) r2167Bits r2167Scale (by decide) r2167S0N2708
#print axioms r2167
end HopfSpec.MixedReport.FrozenRows.RowBatch
