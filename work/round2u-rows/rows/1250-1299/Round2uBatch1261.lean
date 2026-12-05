import Round2uBatch1261P0
import Round2uBatch1261P1
import Round2uBatch1261P2
import Round2uBatch1261P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1261S0N1536 : Budget r1261Packed 1261 r1261Den 0 1536 624 := @join r1261Packed 1261 r1261Den 0 768 768 48 576 r1261Part0 r1261Part1
private theorem r1261S1536N1172 : Budget r1261Packed 1261 r1261Den 1536 1172 1428 := @join r1261Packed 1261 r1261Den 1536 768 404 1403 25 r1261Part2 r1261Part3
private theorem r1261S0N2708 : Budget r1261Packed 1261 r1261Den 0 2708 2052 := @join r1261Packed 1261 r1261Den 0 1536 1172 624 1428 r1261S0N1536 r1261S1536N1172
theorem r1261 : (∑ j : Row, |coeff 1261 j|) ≤ 8/10^11 :=
  close_row 1261 (p:=r1261Packed) (d:=r1261Den) (b:=2052) r1261Bits r1261Scale (by decide) r1261S0N2708
#print axioms r1261
end HopfSpec.MixedReport.FrozenRows.RowBatch
