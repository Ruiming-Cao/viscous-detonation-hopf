import Round2uBatch0819P0
import Round2uBatch0819P1
import Round2uBatch0819P2
import Round2uBatch0819P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0819S0N1536 : Budget r0819Packed 819 r0819Den 0 1536 811 := @join r0819Packed 819 r0819Den 0 768 768 48 763 r0819Part0 r0819Part1
private theorem r0819S1536N1172 : Budget r0819Packed 819 r0819Den 1536 1172 749 := @join r0819Packed 819 r0819Den 1536 768 404 724 25 r0819Part2 r0819Part3
private theorem r0819S0N2708 : Budget r0819Packed 819 r0819Den 0 2708 1560 := @join r0819Packed 819 r0819Den 0 1536 1172 811 749 r0819S0N1536 r0819S1536N1172
theorem r0819 : (∑ j : Row, |coeff 819 j|) ≤ 8/10^11 :=
  close_row 819 (p:=r0819Packed) (d:=r0819Den) (b:=1560) r0819Bits r0819Scale (by decide) r0819S0N2708
#print axioms r0819
end HopfSpec.MixedReport.FrozenRows.RowBatch
