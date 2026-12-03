import Round2uBatch0710P0
import Round2uBatch0710P1
import Round2uBatch0710P2
import Round2uBatch0710P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0710S0N1536 : Budget r0710Packed 710 r0710Den 0 1536 2609 := @join r0710Packed 710 r0710Den 0 768 768 258 2351 r0710Part0 r0710Part1
private theorem r0710S1536N1172 : Budget r0710Packed 710 r0710Den 1536 1172 2321 := @join r0710Packed 710 r0710Den 1536 768 404 2295 26 r0710Part2 r0710Part3
private theorem r0710S0N2708 : Budget r0710Packed 710 r0710Den 0 2708 4930 := @join r0710Packed 710 r0710Den 0 1536 1172 2609 2321 r0710S0N1536 r0710S1536N1172
theorem r0710 : (∑ j : Row, |coeff 710 j|) ≤ 8/10^11 :=
  close_row 710 (p:=r0710Packed) (d:=r0710Den) (b:=4930) r0710Bits r0710Scale (by decide) r0710S0N2708
#print axioms r0710
end HopfSpec.MixedReport.FrozenRows.RowBatch
