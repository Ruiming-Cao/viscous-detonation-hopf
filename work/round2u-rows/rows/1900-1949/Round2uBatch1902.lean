import Round2uBatch1902P0
import Round2uBatch1902P1
import Round2uBatch1902P2
import Round2uBatch1902P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1902S0N1536 : Budget r1902Packed 1902 r1902Den 0 1536 96 := @join r1902Packed 1902 r1902Den 0 768 768 48 48 r1902Part0 r1902Part1
private theorem r1902S1536N1172 : Budget r1902Packed 1902 r1902Den 1536 1172 1152 := @join r1902Packed 1902 r1902Den 1536 768 404 1126 26 r1902Part2 r1902Part3
private theorem r1902S0N2708 : Budget r1902Packed 1902 r1902Den 0 2708 1248 := @join r1902Packed 1902 r1902Den 0 1536 1172 96 1152 r1902S0N1536 r1902S1536N1172
theorem r1902 : (∑ j : Row, |coeff 1902 j|) ≤ 8/10^11 :=
  close_row 1902 (p:=r1902Packed) (d:=r1902Den) (b:=1248) r1902Bits r1902Scale (by decide) r1902S0N2708
#print axioms r1902
end HopfSpec.MixedReport.FrozenRows.RowBatch
