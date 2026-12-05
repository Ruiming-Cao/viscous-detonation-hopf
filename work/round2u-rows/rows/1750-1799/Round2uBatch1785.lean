import Round2uBatch1785P0
import Round2uBatch1785P1
import Round2uBatch1785P2
import Round2uBatch1785P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1785S0N1536 : Budget r1785Packed 1785 r1785Den 0 1536 96 := @join r1785Packed 1785 r1785Den 0 768 768 48 48 r1785Part0 r1785Part1
private theorem r1785S1536N1172 : Budget r1785Packed 1785 r1785Den 1536 1172 933 := @join r1785Packed 1785 r1785Den 1536 768 404 908 25 r1785Part2 r1785Part3
private theorem r1785S0N2708 : Budget r1785Packed 1785 r1785Den 0 2708 1029 := @join r1785Packed 1785 r1785Den 0 1536 1172 96 933 r1785S0N1536 r1785S1536N1172
theorem r1785 : (∑ j : Row, |coeff 1785 j|) ≤ 8/10^11 :=
  close_row 1785 (p:=r1785Packed) (d:=r1785Den) (b:=1029) r1785Bits r1785Scale (by decide) r1785S0N2708
#print axioms r1785
end HopfSpec.MixedReport.FrozenRows.RowBatch
