import Round2uBatch0594P0
import Round2uBatch0594P1
import Round2uBatch0594P2
import Round2uBatch0594P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0594S0N1536 : Budget r0594Packed 594 r0594Den 0 1536 2863 := @join r0594Packed 594 r0594Den 0 768 768 579 2284 r0594Part0 r0594Part1
private theorem r0594S1536N1172 : Budget r0594Packed 594 r0594Den 1536 1172 2317 := @join r0594Packed 594 r0594Den 1536 768 404 2291 26 r0594Part2 r0594Part3
private theorem r0594S0N2708 : Budget r0594Packed 594 r0594Den 0 2708 5180 := @join r0594Packed 594 r0594Den 0 1536 1172 2863 2317 r0594S0N1536 r0594S1536N1172
theorem r0594 : (∑ j : Row, |coeff 594 j|) ≤ 8/10^11 :=
  close_row 594 (p:=r0594Packed) (d:=r0594Den) (b:=5180) r0594Bits r0594Scale (by decide) r0594S0N2708
#print axioms r0594
end HopfSpec.MixedReport.FrozenRows.RowBatch
