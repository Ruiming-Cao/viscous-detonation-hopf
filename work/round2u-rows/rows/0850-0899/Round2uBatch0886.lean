import Round2uBatch0886P0
import Round2uBatch0886P1
import Round2uBatch0886P2
import Round2uBatch0886P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0886S0N1536 : Budget r0886Packed 886 r0886Den 0 1536 2128 := @join r0886Packed 886 r0886Den 0 768 768 48 2080 r0886Part0 r0886Part1
private theorem r0886S1536N1172 : Budget r0886Packed 886 r0886Den 1536 1172 2416 := @join r0886Packed 886 r0886Den 1536 768 404 2390 26 r0886Part2 r0886Part3
private theorem r0886S0N2708 : Budget r0886Packed 886 r0886Den 0 2708 4544 := @join r0886Packed 886 r0886Den 0 1536 1172 2128 2416 r0886S0N1536 r0886S1536N1172
theorem r0886 : (∑ j : Row, |coeff 886 j|) ≤ 8/10^11 :=
  close_row 886 (p:=r0886Packed) (d:=r0886Den) (b:=4544) r0886Bits r0886Scale (by decide) r0886S0N2708
#print axioms r0886
end HopfSpec.MixedReport.FrozenRows.RowBatch
