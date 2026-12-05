import Round2uBatch2108P0
import Round2uBatch2108P1
import Round2uBatch2108P2
import Round2uBatch2108P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2108S0N1536 : Budget r2108Packed 2108 r2108Den 0 1536 96 := @join r2108Packed 2108 r2108Den 0 768 768 48 48 r2108Part0 r2108Part1
private theorem r2108S1536N1172 : Budget r2108Packed 2108 r2108Den 1536 1172 146 := @join r2108Packed 2108 r2108Den 1536 768 404 121 25 r2108Part2 r2108Part3
private theorem r2108S0N2708 : Budget r2108Packed 2108 r2108Den 0 2708 242 := @join r2108Packed 2108 r2108Den 0 1536 1172 96 146 r2108S0N1536 r2108S1536N1172
theorem r2108 : (∑ j : Row, |coeff 2108 j|) ≤ 8/10^11 :=
  close_row 2108 (p:=r2108Packed) (d:=r2108Den) (b:=242) r2108Bits r2108Scale (by decide) r2108S0N2708
#print axioms r2108
end HopfSpec.MixedReport.FrozenRows.RowBatch
