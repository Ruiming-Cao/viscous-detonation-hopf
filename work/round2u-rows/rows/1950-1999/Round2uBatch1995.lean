import Round2uBatch1995P0
import Round2uBatch1995P1
import Round2uBatch1995P2
import Round2uBatch1995P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1995S0N1536 : Budget r1995Packed 1995 r1995Den 0 1536 96 := @join r1995Packed 1995 r1995Den 0 768 768 48 48 r1995Part0 r1995Part1
private theorem r1995S1536N1172 : Budget r1995Packed 1995 r1995Den 1536 1172 351 := @join r1995Packed 1995 r1995Den 1536 768 404 326 25 r1995Part2 r1995Part3
private theorem r1995S0N2708 : Budget r1995Packed 1995 r1995Den 0 2708 447 := @join r1995Packed 1995 r1995Den 0 1536 1172 96 351 r1995S0N1536 r1995S1536N1172
theorem r1995 : (∑ j : Row, |coeff 1995 j|) ≤ 8/10^11 :=
  close_row 1995 (p:=r1995Packed) (d:=r1995Den) (b:=447) r1995Bits r1995Scale (by decide) r1995S0N2708
#print axioms r1995
end HopfSpec.MixedReport.FrozenRows.RowBatch
