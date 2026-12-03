import Round2uBatch0302P0
import Round2uBatch0302P1
import Round2uBatch0302P2
import Round2uBatch0302P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0302S0N1536 : Budget r0302Packed 302 r0302Den 0 1536 3726 := @join r0302Packed 302 r0302Den 0 768 768 1420 2306 r0302Part0 r0302Part1
private theorem r0302S1536N1172 : Budget r0302Packed 302 r0302Den 1536 1172 2220 := @join r0302Packed 302 r0302Den 1536 768 404 2194 26 r0302Part2 r0302Part3
private theorem r0302S0N2708 : Budget r0302Packed 302 r0302Den 0 2708 5946 := @join r0302Packed 302 r0302Den 0 1536 1172 3726 2220 r0302S0N1536 r0302S1536N1172
theorem r0302 : (∑ j : Row, |coeff 302 j|) ≤ 8/10^11 :=
  close_row 302 (p:=r0302Packed) (d:=r0302Den) (b:=5946) r0302Bits r0302Scale (by decide) r0302S0N2708
#print axioms r0302
end HopfSpec.MixedReport.FrozenRows.RowBatch
