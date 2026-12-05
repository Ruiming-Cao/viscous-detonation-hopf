import Round2uBatch2213P0
import Round2uBatch2213P1
import Round2uBatch2213P2
import Round2uBatch2213P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2213S0N1536 : Budget r2213Packed 2213 r2213Den 0 1536 96 := @join r2213Packed 2213 r2213Den 0 768 768 48 48 r2213Part0 r2213Part1
private theorem r2213S1536N1172 : Budget r2213Packed 2213 r2213Den 1536 1172 149 := @join r2213Packed 2213 r2213Den 1536 768 404 118 31 r2213Part2 r2213Part3
private theorem r2213S0N2708 : Budget r2213Packed 2213 r2213Den 0 2708 245 := @join r2213Packed 2213 r2213Den 0 1536 1172 96 149 r2213S0N1536 r2213S1536N1172
theorem r2213 : (∑ j : Row, |coeff 2213 j|) ≤ 8/10^11 :=
  close_row 2213 (p:=r2213Packed) (d:=r2213Den) (b:=245) r2213Bits r2213Scale (by decide) r2213S0N2708
#print axioms r2213
end HopfSpec.MixedReport.FrozenRows.RowBatch
