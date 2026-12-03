import Round2uBatch0625P0
import Round2uBatch0625P1
import Round2uBatch0625P2
import Round2uBatch0625P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0625S0N1536 : Budget r0625Packed 625 r0625Den 0 1536 1680 := @join r0625Packed 625 r0625Den 0 768 768 301 1379 r0625Part0 r0625Part1
private theorem r0625S1536N1172 : Budget r0625Packed 625 r0625Den 1536 1172 1381 := @join r0625Packed 625 r0625Den 1536 768 404 1356 25 r0625Part2 r0625Part3
private theorem r0625S0N2708 : Budget r0625Packed 625 r0625Den 0 2708 3061 := @join r0625Packed 625 r0625Den 0 1536 1172 1680 1381 r0625S0N1536 r0625S1536N1172
theorem r0625 : (∑ j : Row, |coeff 625 j|) ≤ 8/10^11 :=
  close_row 625 (p:=r0625Packed) (d:=r0625Den) (b:=3061) r0625Bits r0625Scale (by decide) r0625S0N2708
#print axioms r0625
end HopfSpec.MixedReport.FrozenRows.RowBatch
