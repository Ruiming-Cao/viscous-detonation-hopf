import Round2uBatch1338P0
import Round2uBatch1338P1
import Round2uBatch1338P2
import Round2uBatch1338P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1338S0N1536 : Budget r1338Packed 1338 r1338Den 0 1536 768 := @join r1338Packed 1338 r1338Den 0 768 768 48 720 r1338Part0 r1338Part1
private theorem r1338S1536N1172 : Budget r1338Packed 1338 r1338Den 1536 1172 2290 := @join r1338Packed 1338 r1338Den 1536 768 404 2264 26 r1338Part2 r1338Part3
private theorem r1338S0N2708 : Budget r1338Packed 1338 r1338Den 0 2708 3058 := @join r1338Packed 1338 r1338Den 0 1536 1172 768 2290 r1338S0N1536 r1338S1536N1172
theorem r1338 : (∑ j : Row, |coeff 1338 j|) ≤ 8/10^11 :=
  close_row 1338 (p:=r1338Packed) (d:=r1338Den) (b:=3058) r1338Bits r1338Scale (by decide) r1338S0N2708
#print axioms r1338
end HopfSpec.MixedReport.FrozenRows.RowBatch
