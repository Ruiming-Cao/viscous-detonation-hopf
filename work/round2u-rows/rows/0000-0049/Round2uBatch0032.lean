import Round2uBatch0032P0
import Round2uBatch0032P1
import Round2uBatch0032P2
import Round2uBatch0032P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0032S0N1536 : Budget r0032Packed 32 r0032Den 0 1536 1086 := @join r0032Packed 32 r0032Den 0 768 768 522 564 r0032Part0 r0032Part1
private theorem r0032S1536N1172 : Budget r0032Packed 32 r0032Den 1536 1172 603 := @join r0032Packed 32 r0032Den 1536 768 404 578 25 r0032Part2 r0032Part3
private theorem r0032S0N2708 : Budget r0032Packed 32 r0032Den 0 2708 1689 := @join r0032Packed 32 r0032Den 0 1536 1172 1086 603 r0032S0N1536 r0032S1536N1172
theorem r0032 : (∑ j : Row, |coeff 32 j|) ≤ 8/10^11 :=
  close_row 32 (p:=r0032Packed) (d:=r0032Den) (b:=1689) r0032Bits r0032Scale (by decide) r0032S0N2708
#print axioms r0032
end HopfSpec.MixedReport.FrozenRows.RowBatch
