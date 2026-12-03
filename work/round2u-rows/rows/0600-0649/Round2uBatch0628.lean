import Round2uBatch0628P0
import Round2uBatch0628P1
import Round2uBatch0628P2
import Round2uBatch0628P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0628S0N1536 : Budget r0628Packed 628 r0628Den 0 1536 724 := @join r0628Packed 628 r0628Den 0 768 768 144 580 r0628Part0 r0628Part1
private theorem r0628S1536N1172 : Budget r0628Packed 628 r0628Den 1536 1172 625 := @join r0628Packed 628 r0628Den 1536 768 404 600 25 r0628Part2 r0628Part3
private theorem r0628S0N2708 : Budget r0628Packed 628 r0628Den 0 2708 1349 := @join r0628Packed 628 r0628Den 0 1536 1172 724 625 r0628S0N1536 r0628S1536N1172
theorem r0628 : (∑ j : Row, |coeff 628 j|) ≤ 8/10^11 :=
  close_row 628 (p:=r0628Packed) (d:=r0628Den) (b:=1349) r0628Bits r0628Scale (by decide) r0628S0N2708
#print axioms r0628
end HopfSpec.MixedReport.FrozenRows.RowBatch
