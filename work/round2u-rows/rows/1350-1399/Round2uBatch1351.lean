import Round2uBatch1351P0
import Round2uBatch1351P1
import Round2uBatch1351P2
import Round2uBatch1351P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1351S0N1536 : Budget r1351Packed 1351 r1351Den 0 1536 350 := @join r1351Packed 1351 r1351Den 0 768 768 48 302 r1351Part0 r1351Part1
private theorem r1351S1536N1172 : Budget r1351Packed 1351 r1351Den 1536 1172 817 := @join r1351Packed 1351 r1351Den 1536 768 404 792 25 r1351Part2 r1351Part3
private theorem r1351S0N2708 : Budget r1351Packed 1351 r1351Den 0 2708 1167 := @join r1351Packed 1351 r1351Den 0 1536 1172 350 817 r1351S0N1536 r1351S1536N1172
theorem r1351 : (∑ j : Row, |coeff 1351 j|) ≤ 8/10^11 :=
  close_row 1351 (p:=r1351Packed) (d:=r1351Den) (b:=1167) r1351Bits r1351Scale (by decide) r1351S0N2708
#print axioms r1351
end HopfSpec.MixedReport.FrozenRows.RowBatch
