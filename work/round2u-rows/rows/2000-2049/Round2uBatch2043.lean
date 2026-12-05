import Round2uBatch2043P0
import Round2uBatch2043P1
import Round2uBatch2043P2
import Round2uBatch2043P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2043S0N1536 : Budget r2043Packed 2043 r2043Den 0 1536 96 := @join r2043Packed 2043 r2043Den 0 768 768 48 48 r2043Part0 r2043Part1
private theorem r2043S1536N1172 : Budget r2043Packed 2043 r2043Den 1536 1172 297 := @join r2043Packed 2043 r2043Den 1536 768 404 272 25 r2043Part2 r2043Part3
private theorem r2043S0N2708 : Budget r2043Packed 2043 r2043Den 0 2708 393 := @join r2043Packed 2043 r2043Den 0 1536 1172 96 297 r2043S0N1536 r2043S1536N1172
theorem r2043 : (∑ j : Row, |coeff 2043 j|) ≤ 8/10^11 :=
  close_row 2043 (p:=r2043Packed) (d:=r2043Den) (b:=393) r2043Bits r2043Scale (by decide) r2043S0N2708
#print axioms r2043
end HopfSpec.MixedReport.FrozenRows.RowBatch
