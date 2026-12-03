import Round2uBatch0567P0
import Round2uBatch0567P1
import Round2uBatch0567P2
import Round2uBatch0567P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0567S0N1536 : Budget r0567Packed 567 r0567Den 0 1536 1021 := @join r0567Packed 567 r0567Den 0 768 768 267 754 r0567Part0 r0567Part1
private theorem r0567S1536N1172 : Budget r0567Packed 567 r0567Den 1536 1172 793 := @join r0567Packed 567 r0567Den 1536 768 404 768 25 r0567Part2 r0567Part3
private theorem r0567S0N2708 : Budget r0567Packed 567 r0567Den 0 2708 1814 := @join r0567Packed 567 r0567Den 0 1536 1172 1021 793 r0567S0N1536 r0567S1536N1172
theorem r0567 : (∑ j : Row, |coeff 567 j|) ≤ 8/10^11 :=
  close_row 567 (p:=r0567Packed) (d:=r0567Den) (b:=1814) r0567Bits r0567Scale (by decide) r0567S0N2708
#print axioms r0567
end HopfSpec.MixedReport.FrozenRows.RowBatch
