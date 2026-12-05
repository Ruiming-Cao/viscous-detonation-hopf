import Round2uBatch1942P0
import Round2uBatch1942P1
import Round2uBatch1942P2
import Round2uBatch1942P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1942S0N1536 : Budget r1942Packed 1942 r1942Den 0 1536 96 := @join r1942Packed 1942 r1942Den 0 768 768 48 48 r1942Part0 r1942Part1
private theorem r1942S1536N1172 : Budget r1942Packed 1942 r1942Den 1536 1172 932 := @join r1942Packed 1942 r1942Den 1536 768 404 907 25 r1942Part2 r1942Part3
private theorem r1942S0N2708 : Budget r1942Packed 1942 r1942Den 0 2708 1028 := @join r1942Packed 1942 r1942Den 0 1536 1172 96 932 r1942S0N1536 r1942S1536N1172
theorem r1942 : (∑ j : Row, |coeff 1942 j|) ≤ 8/10^11 :=
  close_row 1942 (p:=r1942Packed) (d:=r1942Den) (b:=1028) r1942Bits r1942Scale (by decide) r1942S0N2708
#print axioms r1942
end HopfSpec.MixedReport.FrozenRows.RowBatch
