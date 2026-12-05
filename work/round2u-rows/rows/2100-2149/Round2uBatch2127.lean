import Round2uBatch2127P0
import Round2uBatch2127P1
import Round2uBatch2127P2
import Round2uBatch2127P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2127S0N1536 : Budget r2127Packed 2127 r2127Den 0 1536 96 := @join r2127Packed 2127 r2127Den 0 768 768 48 48 r2127Part0 r2127Part1
private theorem r2127S1536N1172 : Budget r2127Packed 2127 r2127Den 1536 1172 179 := @join r2127Packed 2127 r2127Den 1536 768 404 154 25 r2127Part2 r2127Part3
private theorem r2127S0N2708 : Budget r2127Packed 2127 r2127Den 0 2708 275 := @join r2127Packed 2127 r2127Den 0 1536 1172 96 179 r2127S0N1536 r2127S1536N1172
theorem r2127 : (∑ j : Row, |coeff 2127 j|) ≤ 8/10^11 :=
  close_row 2127 (p:=r2127Packed) (d:=r2127Den) (b:=275) r2127Bits r2127Scale (by decide) r2127S0N2708
#print axioms r2127
end HopfSpec.MixedReport.FrozenRows.RowBatch
