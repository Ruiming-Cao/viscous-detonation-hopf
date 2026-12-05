import Round2uBatch0948P0
import Round2uBatch0948P1
import Round2uBatch0948P2
import Round2uBatch0948P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0948S0N1536 : Budget r0948Packed 948 r0948Den 0 1536 524 := @join r0948Packed 948 r0948Den 0 768 768 48 476 r0948Part0 r0948Part1
private theorem r0948S1536N1172 : Budget r0948Packed 948 r0948Den 1536 1172 592 := @join r0948Packed 948 r0948Den 1536 768 404 567 25 r0948Part2 r0948Part3
private theorem r0948S0N2708 : Budget r0948Packed 948 r0948Den 0 2708 1116 := @join r0948Packed 948 r0948Den 0 1536 1172 524 592 r0948S0N1536 r0948S1536N1172
theorem r0948 : (∑ j : Row, |coeff 948 j|) ≤ 8/10^11 :=
  close_row 948 (p:=r0948Packed) (d:=r0948Den) (b:=1116) r0948Bits r0948Scale (by decide) r0948S0N2708
#print axioms r0948
end HopfSpec.MixedReport.FrozenRows.RowBatch
