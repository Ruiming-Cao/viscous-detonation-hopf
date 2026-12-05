import Round2uBatch1302P0
import Round2uBatch1302P1
import Round2uBatch1302P2
import Round2uBatch1302P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1302S0N1536 : Budget r1302Packed 1302 r1302Den 0 1536 883 := @join r1302Packed 1302 r1302Den 0 768 768 48 835 r1302Part0 r1302Part1
private theorem r1302S1536N1172 : Budget r1302Packed 1302 r1302Den 1536 1172 2385 := @join r1302Packed 1302 r1302Den 1536 768 404 2360 25 r1302Part2 r1302Part3
private theorem r1302S0N2708 : Budget r1302Packed 1302 r1302Den 0 2708 3268 := @join r1302Packed 1302 r1302Den 0 1536 1172 883 2385 r1302S0N1536 r1302S1536N1172
theorem r1302 : (∑ j : Row, |coeff 1302 j|) ≤ 8/10^11 :=
  close_row 1302 (p:=r1302Packed) (d:=r1302Den) (b:=3268) r1302Bits r1302Scale (by decide) r1302S0N2708
#print axioms r1302
end HopfSpec.MixedReport.FrozenRows.RowBatch
