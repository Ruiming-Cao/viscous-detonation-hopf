import Round2uBatch2148P0
import Round2uBatch2148P1
import Round2uBatch2148P2
import Round2uBatch2148P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2148S0N1536 : Budget r2148Packed 2148 r2148Den 0 1536 96 := @join r2148Packed 2148 r2148Den 0 768 768 48 48 r2148Part0 r2148Part1
private theorem r2148S1536N1172 : Budget r2148Packed 2148 r2148Den 1536 1172 111 := @join r2148Packed 2148 r2148Den 1536 768 404 86 25 r2148Part2 r2148Part3
private theorem r2148S0N2708 : Budget r2148Packed 2148 r2148Den 0 2708 207 := @join r2148Packed 2148 r2148Den 0 1536 1172 96 111 r2148S0N1536 r2148S1536N1172
theorem r2148 : (∑ j : Row, |coeff 2148 j|) ≤ 8/10^11 :=
  close_row 2148 (p:=r2148Packed) (d:=r2148Den) (b:=207) r2148Bits r2148Scale (by decide) r2148S0N2708
#print axioms r2148
end HopfSpec.MixedReport.FrozenRows.RowBatch
