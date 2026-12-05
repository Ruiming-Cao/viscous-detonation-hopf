import Round2uBatch0903P0
import Round2uBatch0903P1
import Round2uBatch0903P2
import Round2uBatch0903P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0903S0N1536 : Budget r0903Packed 903 r0903Den 0 1536 764 := @join r0903Packed 903 r0903Den 0 768 768 48 716 r0903Part0 r0903Part1
private theorem r0903S1536N1172 : Budget r0903Packed 903 r0903Den 1536 1172 734 := @join r0903Packed 903 r0903Den 1536 768 404 709 25 r0903Part2 r0903Part3
private theorem r0903S0N2708 : Budget r0903Packed 903 r0903Den 0 2708 1498 := @join r0903Packed 903 r0903Den 0 1536 1172 764 734 r0903S0N1536 r0903S1536N1172
theorem r0903 : (∑ j : Row, |coeff 903 j|) ≤ 8/10^11 :=
  close_row 903 (p:=r0903Packed) (d:=r0903Den) (b:=1498) r0903Bits r0903Scale (by decide) r0903S0N2708
#print axioms r0903
end HopfSpec.MixedReport.FrozenRows.RowBatch
