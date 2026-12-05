import Round2uBatch1886P0
import Round2uBatch1886P1
import Round2uBatch1886P2
import Round2uBatch1886P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1886S0N1536 : Budget r1886Packed 1886 r1886Den 0 1536 96 := @join r1886Packed 1886 r1886Den 0 768 768 48 48 r1886Part0 r1886Part1
private theorem r1886S1536N1172 : Budget r1886Packed 1886 r1886Den 1536 1172 1183 := @join r1886Packed 1886 r1886Den 1536 768 404 1157 26 r1886Part2 r1886Part3
private theorem r1886S0N2708 : Budget r1886Packed 1886 r1886Den 0 2708 1279 := @join r1886Packed 1886 r1886Den 0 1536 1172 96 1183 r1886S0N1536 r1886S1536N1172
theorem r1886 : (∑ j : Row, |coeff 1886 j|) ≤ 8/10^11 :=
  close_row 1886 (p:=r1886Packed) (d:=r1886Den) (b:=1279) r1886Bits r1886Scale (by decide) r1886S0N2708
#print axioms r1886
end HopfSpec.MixedReport.FrozenRows.RowBatch
