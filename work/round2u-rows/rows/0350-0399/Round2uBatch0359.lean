import Round2uBatch0359P0
import Round2uBatch0359P1
import Round2uBatch0359P2
import Round2uBatch0359P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0359S0N1536 : Budget r0359Packed 359 r0359Den 0 1536 1201 := @join r0359Packed 359 r0359Den 0 768 768 454 747 r0359Part0 r0359Part1
private theorem r0359S1536N1172 : Budget r0359Packed 359 r0359Den 1536 1172 793 := @join r0359Packed 359 r0359Den 1536 768 404 768 25 r0359Part2 r0359Part3
private theorem r0359S0N2708 : Budget r0359Packed 359 r0359Den 0 2708 1994 := @join r0359Packed 359 r0359Den 0 1536 1172 1201 793 r0359S0N1536 r0359S1536N1172
theorem r0359 : (∑ j : Row, |coeff 359 j|) ≤ 8/10^11 :=
  close_row 359 (p:=r0359Packed) (d:=r0359Den) (b:=1994) r0359Bits r0359Scale (by decide) r0359S0N2708
#print axioms r0359
end HopfSpec.MixedReport.FrozenRows.RowBatch
