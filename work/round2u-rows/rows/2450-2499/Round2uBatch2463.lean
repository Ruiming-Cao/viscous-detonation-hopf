import Round2uBatch2463P0
import Round2uBatch2463P1
import Round2uBatch2463P2
import Round2uBatch2463P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2463S0N1536 : Budget r2463Packed 2463 r2463Den 0 1536 96 := @join r2463Packed 2463 r2463Den 0 768 768 48 48 r2463Part0 r2463Part1
private theorem r2463S1536N1172 : Budget r2463Packed 2463 r2463Den 1536 1172 1619 := @join r2463Packed 2463 r2463Den 1536 768 404 48 1571 r2463Part2 r2463Part3
private theorem r2463S0N2708 : Budget r2463Packed 2463 r2463Den 0 2708 1715 := @join r2463Packed 2463 r2463Den 0 1536 1172 96 1619 r2463S0N1536 r2463S1536N1172
theorem r2463 : (∑ j : Row, |coeff 2463 j|) ≤ 8/10^11 :=
  close_row 2463 (p:=r2463Packed) (d:=r2463Den) (b:=1715) r2463Bits r2463Scale (by decide) r2463S0N2708
#print axioms r2463
end HopfSpec.MixedReport.FrozenRows.RowBatch
