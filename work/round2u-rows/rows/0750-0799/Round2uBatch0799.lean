import Round2uBatch0799P0
import Round2uBatch0799P1
import Round2uBatch0799P2
import Round2uBatch0799P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0799S0N1536 : Budget r0799Packed 799 r0799Den 0 1536 856 := @join r0799Packed 799 r0799Den 0 768 768 48 808 r0799Part0 r0799Part1
private theorem r0799S1536N1172 : Budget r0799Packed 799 r0799Den 1536 1172 824 := @join r0799Packed 799 r0799Den 1536 768 404 799 25 r0799Part2 r0799Part3
private theorem r0799S0N2708 : Budget r0799Packed 799 r0799Den 0 2708 1680 := @join r0799Packed 799 r0799Den 0 1536 1172 856 824 r0799S0N1536 r0799S1536N1172
theorem r0799 : (∑ j : Row, |coeff 799 j|) ≤ 8/10^11 :=
  close_row 799 (p:=r0799Packed) (d:=r0799Den) (b:=1680) r0799Bits r0799Scale (by decide) r0799S0N2708
#print axioms r0799
end HopfSpec.MixedReport.FrozenRows.RowBatch
