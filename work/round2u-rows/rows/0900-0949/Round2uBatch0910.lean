import Round2uBatch0910P0
import Round2uBatch0910P1
import Round2uBatch0910P2
import Round2uBatch0910P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0910S0N1536 : Budget r0910Packed 910 r0910Den 0 1536 1977 := @join r0910Packed 910 r0910Den 0 768 768 48 1929 r0910Part0 r0910Part1
private theorem r0910S1536N1172 : Budget r0910Packed 910 r0910Den 1536 1172 2199 := @join r0910Packed 910 r0910Den 1536 768 404 2173 26 r0910Part2 r0910Part3
private theorem r0910S0N2708 : Budget r0910Packed 910 r0910Den 0 2708 4176 := @join r0910Packed 910 r0910Den 0 1536 1172 1977 2199 r0910S0N1536 r0910S1536N1172
theorem r0910 : (∑ j : Row, |coeff 910 j|) ≤ 8/10^11 :=
  close_row 910 (p:=r0910Packed) (d:=r0910Den) (b:=4176) r0910Bits r0910Scale (by decide) r0910S0N2708
#print axioms r0910
end HopfSpec.MixedReport.FrozenRows.RowBatch
