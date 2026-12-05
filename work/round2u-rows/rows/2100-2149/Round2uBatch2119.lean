import Round2uBatch2119P0
import Round2uBatch2119P1
import Round2uBatch2119P2
import Round2uBatch2119P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2119S0N1536 : Budget r2119Packed 2119 r2119Den 0 1536 96 := @join r2119Packed 2119 r2119Den 0 768 768 48 48 r2119Part0 r2119Part1
private theorem r2119S1536N1172 : Budget r2119Packed 2119 r2119Den 1536 1172 174 := @join r2119Packed 2119 r2119Den 1536 768 404 149 25 r2119Part2 r2119Part3
private theorem r2119S0N2708 : Budget r2119Packed 2119 r2119Den 0 2708 270 := @join r2119Packed 2119 r2119Den 0 1536 1172 96 174 r2119S0N1536 r2119S1536N1172
theorem r2119 : (∑ j : Row, |coeff 2119 j|) ≤ 8/10^11 :=
  close_row 2119 (p:=r2119Packed) (d:=r2119Den) (b:=270) r2119Bits r2119Scale (by decide) r2119S0N2708
#print axioms r2119
end HopfSpec.MixedReport.FrozenRows.RowBatch
