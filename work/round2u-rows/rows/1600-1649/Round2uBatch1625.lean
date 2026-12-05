import Round2uBatch1625P0
import Round2uBatch1625P1
import Round2uBatch1625P2
import Round2uBatch1625P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1625S0N1536 : Budget r1625Packed 1625 r1625Den 0 1536 96 := @join r1625Packed 1625 r1625Den 0 768 768 48 48 r1625Part0 r1625Part1
private theorem r1625S1536N1172 : Budget r1625Packed 1625 r1625Den 1536 1172 1271 := @join r1625Packed 1625 r1625Den 1536 768 404 1246 25 r1625Part2 r1625Part3
private theorem r1625S0N2708 : Budget r1625Packed 1625 r1625Den 0 2708 1367 := @join r1625Packed 1625 r1625Den 0 1536 1172 96 1271 r1625S0N1536 r1625S1536N1172
theorem r1625 : (∑ j : Row, |coeff 1625 j|) ≤ 8/10^11 :=
  close_row 1625 (p:=r1625Packed) (d:=r1625Den) (b:=1367) r1625Bits r1625Scale (by decide) r1625S0N2708
#print axioms r1625
end HopfSpec.MixedReport.FrozenRows.RowBatch
