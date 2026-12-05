import Round2uBatch0753P0
import Round2uBatch0753P1
import Round2uBatch0753P2
import Round2uBatch0753P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0753S0N1536 : Budget r0753Packed 753 r0753Den 0 1536 1457 := @join r0753Packed 753 r0753Den 0 768 768 86 1371 r0753Part0 r0753Part1
private theorem r0753S1536N1172 : Budget r0753Packed 753 r0753Den 1536 1172 1402 := @join r0753Packed 753 r0753Den 1536 768 404 1377 25 r0753Part2 r0753Part3
private theorem r0753S0N2708 : Budget r0753Packed 753 r0753Den 0 2708 2859 := @join r0753Packed 753 r0753Den 0 1536 1172 1457 1402 r0753S0N1536 r0753S1536N1172
theorem r0753 : (∑ j : Row, |coeff 753 j|) ≤ 8/10^11 :=
  close_row 753 (p:=r0753Packed) (d:=r0753Den) (b:=2859) r0753Bits r0753Scale (by decide) r0753S0N2708
#print axioms r0753
end HopfSpec.MixedReport.FrozenRows.RowBatch
