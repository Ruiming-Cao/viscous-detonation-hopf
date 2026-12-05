import Round2uBatch2046P0
import Round2uBatch2046P1
import Round2uBatch2046P2
import Round2uBatch2046P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2046S0N1536 : Budget r2046Packed 2046 r2046Den 0 1536 96 := @join r2046Packed 2046 r2046Den 0 768 768 48 48 r2046Part0 r2046Part1
private theorem r2046S1536N1172 : Budget r2046Packed 2046 r2046Den 1536 1172 593 := @join r2046Packed 2046 r2046Den 1536 768 404 568 25 r2046Part2 r2046Part3
private theorem r2046S0N2708 : Budget r2046Packed 2046 r2046Den 0 2708 689 := @join r2046Packed 2046 r2046Den 0 1536 1172 96 593 r2046S0N1536 r2046S1536N1172
theorem r2046 : (∑ j : Row, |coeff 2046 j|) ≤ 8/10^11 :=
  close_row 2046 (p:=r2046Packed) (d:=r2046Den) (b:=689) r2046Bits r2046Scale (by decide) r2046S0N2708
#print axioms r2046
end HopfSpec.MixedReport.FrozenRows.RowBatch
