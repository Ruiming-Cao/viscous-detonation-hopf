import Round2uBatch0119P0
import Round2uBatch0119P1
import Round2uBatch0119P2
import Round2uBatch0119P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0119S0N1536 : Budget r0119Packed 119 r0119Den 0 1536 1394 := @join r0119Packed 119 r0119Den 0 768 768 660 734 r0119Part0 r0119Part1
private theorem r0119S1536N1172 : Budget r0119Packed 119 r0119Den 1536 1172 764 := @join r0119Packed 119 r0119Den 1536 768 404 739 25 r0119Part2 r0119Part3
private theorem r0119S0N2708 : Budget r0119Packed 119 r0119Den 0 2708 2158 := @join r0119Packed 119 r0119Den 0 1536 1172 1394 764 r0119S0N1536 r0119S1536N1172
theorem r0119 : (∑ j : Row, |coeff 119 j|) ≤ 8/10^11 :=
  close_row 119 (p:=r0119Packed) (d:=r0119Den) (b:=2158) r0119Bits r0119Scale (by decide) r0119S0N2708
#print axioms r0119
end HopfSpec.MixedReport.FrozenRows.RowBatch
