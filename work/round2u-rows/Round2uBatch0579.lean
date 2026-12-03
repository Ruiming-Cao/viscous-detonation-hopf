import Round2uBatch0579P0
import Round2uBatch0579P1
import Round2uBatch0579P2
import Round2uBatch0579P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0579S0N1536 : Budget r0579Packed 579 r0579Den 0 1536 1011 := @join r0579Packed 579 r0579Den 0 768 768 252 759 r0579Part0 r0579Part1
private theorem r0579S1536N1172 : Budget r0579Packed 579 r0579Den 1536 1172 814 := @join r0579Packed 579 r0579Den 1536 768 404 789 25 r0579Part2 r0579Part3
private theorem r0579S0N2708 : Budget r0579Packed 579 r0579Den 0 2708 1825 := @join r0579Packed 579 r0579Den 0 1536 1172 1011 814 r0579S0N1536 r0579S1536N1172
theorem r0579 : (∑ j : Row, |coeff 579 j|) ≤ 8/10^11 :=
  close_row 579 (p:=r0579Packed) (d:=r0579Den) (b:=1825) r0579Bits r0579Scale (by decide) r0579S0N2708
#print axioms r0579
end HopfSpec.MixedReport.FrozenRows.RowBatch
