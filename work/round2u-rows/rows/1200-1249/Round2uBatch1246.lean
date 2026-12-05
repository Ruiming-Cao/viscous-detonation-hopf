import Round2uBatch1246P0
import Round2uBatch1246P1
import Round2uBatch1246P2
import Round2uBatch1246P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1246S0N1536 : Budget r1246Packed 1246 r1246Den 0 1536 943 := @join r1246Packed 1246 r1246Den 0 768 768 48 895 r1246Part0 r1246Part1
private theorem r1246S1536N1172 : Budget r1246Packed 1246 r1246Den 1536 1172 2386 := @join r1246Packed 1246 r1246Den 1536 768 404 2361 25 r1246Part2 r1246Part3
private theorem r1246S0N2708 : Budget r1246Packed 1246 r1246Den 0 2708 3329 := @join r1246Packed 1246 r1246Den 0 1536 1172 943 2386 r1246S0N1536 r1246S1536N1172
theorem r1246 : (∑ j : Row, |coeff 1246 j|) ≤ 8/10^11 :=
  close_row 1246 (p:=r1246Packed) (d:=r1246Den) (b:=3329) r1246Bits r1246Scale (by decide) r1246S0N2708
#print axioms r1246
end HopfSpec.MixedReport.FrozenRows.RowBatch
