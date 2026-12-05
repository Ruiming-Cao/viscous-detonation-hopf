import Round2uBatch0942P0
import Round2uBatch0942P1
import Round2uBatch0942P2
import Round2uBatch0942P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0942S0N1536 : Budget r0942Packed 942 r0942Den 0 1536 1891 := @join r0942Packed 942 r0942Den 0 768 768 48 1843 r0942Part0 r0942Part1
private theorem r0942S1536N1172 : Budget r0942Packed 942 r0942Den 1536 1172 2360 := @join r0942Packed 942 r0942Den 1536 768 404 2334 26 r0942Part2 r0942Part3
private theorem r0942S0N2708 : Budget r0942Packed 942 r0942Den 0 2708 4251 := @join r0942Packed 942 r0942Den 0 1536 1172 1891 2360 r0942S0N1536 r0942S1536N1172
theorem r0942 : (∑ j : Row, |coeff 942 j|) ≤ 8/10^11 :=
  close_row 942 (p:=r0942Packed) (d:=r0942Den) (b:=4251) r0942Bits r0942Scale (by decide) r0942S0N2708
#print axioms r0942
end HopfSpec.MixedReport.FrozenRows.RowBatch
