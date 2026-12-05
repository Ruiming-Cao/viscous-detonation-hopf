import Round2uBatch2179P0
import Round2uBatch2179P1
import Round2uBatch2179P2
import Round2uBatch2179P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2179S0N1536 : Budget r2179Packed 2179 r2179Den 0 1536 96 := @join r2179Packed 2179 r2179Den 0 768 768 48 48 r2179Part0 r2179Part1
private theorem r2179S1536N1172 : Budget r2179Packed 2179 r2179Den 1536 1172 138 := @join r2179Packed 2179 r2179Den 1536 768 404 113 25 r2179Part2 r2179Part3
private theorem r2179S0N2708 : Budget r2179Packed 2179 r2179Den 0 2708 234 := @join r2179Packed 2179 r2179Den 0 1536 1172 96 138 r2179S0N1536 r2179S1536N1172
theorem r2179 : (∑ j : Row, |coeff 2179 j|) ≤ 8/10^11 :=
  close_row 2179 (p:=r2179Packed) (d:=r2179Den) (b:=234) r2179Bits r2179Scale (by decide) r2179S0N2708
#print axioms r2179
end HopfSpec.MixedReport.FrozenRows.RowBatch
