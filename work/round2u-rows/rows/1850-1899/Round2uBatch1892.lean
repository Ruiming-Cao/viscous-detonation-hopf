import Round2uBatch1892P0
import Round2uBatch1892P1
import Round2uBatch1892P2
import Round2uBatch1892P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1892S0N1536 : Budget r1892Packed 1892 r1892Den 0 1536 96 := @join r1892Packed 1892 r1892Den 0 768 768 48 48 r1892Part0 r1892Part1
private theorem r1892S1536N1172 : Budget r1892Packed 1892 r1892Den 1536 1172 292 := @join r1892Packed 1892 r1892Den 1536 768 404 267 25 r1892Part2 r1892Part3
private theorem r1892S0N2708 : Budget r1892Packed 1892 r1892Den 0 2708 388 := @join r1892Packed 1892 r1892Den 0 1536 1172 96 292 r1892S0N1536 r1892S1536N1172
theorem r1892 : (∑ j : Row, |coeff 1892 j|) ≤ 8/10^11 :=
  close_row 1892 (p:=r1892Packed) (d:=r1892Den) (b:=388) r1892Bits r1892Scale (by decide) r1892S0N2708
#print axioms r1892
end HopfSpec.MixedReport.FrozenRows.RowBatch
