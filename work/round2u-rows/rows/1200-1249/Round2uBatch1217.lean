import Round2uBatch1217P0
import Round2uBatch1217P1
import Round2uBatch1217P2
import Round2uBatch1217P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1217S0N1536 : Budget r1217Packed 1217 r1217Den 0 1536 640 := @join r1217Packed 1217 r1217Den 0 768 768 48 592 r1217Part0 r1217Part1
private theorem r1217S1536N1172 : Budget r1217Packed 1217 r1217Den 1536 1172 1363 := @join r1217Packed 1217 r1217Den 1536 768 404 1338 25 r1217Part2 r1217Part3
private theorem r1217S0N2708 : Budget r1217Packed 1217 r1217Den 0 2708 2003 := @join r1217Packed 1217 r1217Den 0 1536 1172 640 1363 r1217S0N1536 r1217S1536N1172
theorem r1217 : (∑ j : Row, |coeff 1217 j|) ≤ 8/10^11 :=
  close_row 1217 (p:=r1217Packed) (d:=r1217Den) (b:=2003) r1217Bits r1217Scale (by decide) r1217S0N2708
#print axioms r1217
end HopfSpec.MixedReport.FrozenRows.RowBatch
