import Round2uBatch1293P0
import Round2uBatch1293P1
import Round2uBatch1293P2
import Round2uBatch1293P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1293S0N1536 : Budget r1293Packed 1293 r1293Den 0 1536 564 := @join r1293Packed 1293 r1293Den 0 768 768 48 516 r1293Part0 r1293Part1
private theorem r1293S1536N1172 : Budget r1293Packed 1293 r1293Den 1536 1172 1371 := @join r1293Packed 1293 r1293Den 1536 768 404 1346 25 r1293Part2 r1293Part3
private theorem r1293S0N2708 : Budget r1293Packed 1293 r1293Den 0 2708 1935 := @join r1293Packed 1293 r1293Den 0 1536 1172 564 1371 r1293S0N1536 r1293S1536N1172
theorem r1293 : (∑ j : Row, |coeff 1293 j|) ≤ 8/10^11 :=
  close_row 1293 (p:=r1293Packed) (d:=r1293Den) (b:=1935) r1293Bits r1293Scale (by decide) r1293S0N2708
#print axioms r1293
end HopfSpec.MixedReport.FrozenRows.RowBatch
