import Round2uBatch0307P0
import Round2uBatch0307P1
import Round2uBatch0307P2
import Round2uBatch0307P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0307S0N1536 : Budget r0307Packed 307 r0307Den 0 1536 1258 := @join r0307Packed 307 r0307Den 0 768 768 506 752 r0307Part0 r0307Part1
private theorem r0307S1536N1172 : Budget r0307Packed 307 r0307Den 1536 1172 823 := @join r0307Packed 307 r0307Den 1536 768 404 798 25 r0307Part2 r0307Part3
private theorem r0307S0N2708 : Budget r0307Packed 307 r0307Den 0 2708 2081 := @join r0307Packed 307 r0307Den 0 1536 1172 1258 823 r0307S0N1536 r0307S1536N1172
theorem r0307 : (∑ j : Row, |coeff 307 j|) ≤ 8/10^11 :=
  close_row 307 (p:=r0307Packed) (d:=r0307Den) (b:=2081) r0307Bits r0307Scale (by decide) r0307S0N2708
#print axioms r0307
end HopfSpec.MixedReport.FrozenRows.RowBatch
