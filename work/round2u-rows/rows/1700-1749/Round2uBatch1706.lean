import Round2uBatch1706P0
import Round2uBatch1706P1
import Round2uBatch1706P2
import Round2uBatch1706P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1706S0N1536 : Budget r1706Packed 1706 r1706Den 0 1536 96 := @join r1706Packed 1706 r1706Den 0 768 768 48 48 r1706Part0 r1706Part1
private theorem r1706S1536N1172 : Budget r1706Packed 1706 r1706Den 1536 1172 1882 := @join r1706Packed 1706 r1706Den 1536 768 404 1856 26 r1706Part2 r1706Part3
private theorem r1706S0N2708 : Budget r1706Packed 1706 r1706Den 0 2708 1978 := @join r1706Packed 1706 r1706Den 0 1536 1172 96 1882 r1706S0N1536 r1706S1536N1172
theorem r1706 : (∑ j : Row, |coeff 1706 j|) ≤ 8/10^11 :=
  close_row 1706 (p:=r1706Packed) (d:=r1706Den) (b:=1978) r1706Bits r1706Scale (by decide) r1706S0N2708
#print axioms r1706
end HopfSpec.MixedReport.FrozenRows.RowBatch
