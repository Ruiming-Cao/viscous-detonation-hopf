import Round2uBatch1062P0
import Round2uBatch1062P1
import Round2uBatch1062P2
import Round2uBatch1062P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1062S0N1536 : Budget r1062Packed 1062 r1062Den 0 1536 1466 := @join r1062Packed 1062 r1062Den 0 768 768 48 1418 r1062Part0 r1062Part1
private theorem r1062S1536N1172 : Budget r1062Packed 1062 r1062Den 1536 1172 2285 := @join r1062Packed 1062 r1062Den 1536 768 404 2260 25 r1062Part2 r1062Part3
private theorem r1062S0N2708 : Budget r1062Packed 1062 r1062Den 0 2708 3751 := @join r1062Packed 1062 r1062Den 0 1536 1172 1466 2285 r1062S0N1536 r1062S1536N1172
theorem r1062 : (∑ j : Row, |coeff 1062 j|) ≤ 8/10^11 :=
  close_row 1062 (p:=r1062Packed) (d:=r1062Den) (b:=3751) r1062Bits r1062Scale (by decide) r1062S0N2708
#print axioms r1062
end HopfSpec.MixedReport.FrozenRows.RowBatch
