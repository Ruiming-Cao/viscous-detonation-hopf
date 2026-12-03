import Round2uBatch0732P0
import Round2uBatch0732P1
import Round2uBatch0732P2
import Round2uBatch0732P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0732S0N1536 : Budget r0732Packed 732 r0732Den 0 1536 636 := @join r0732Packed 732 r0732Den 0 768 768 78 558 r0732Part0 r0732Part1
private theorem r0732S1536N1172 : Budget r0732Packed 732 r0732Den 1536 1172 577 := @join r0732Packed 732 r0732Den 1536 768 404 552 25 r0732Part2 r0732Part3
private theorem r0732S0N2708 : Budget r0732Packed 732 r0732Den 0 2708 1213 := @join r0732Packed 732 r0732Den 0 1536 1172 636 577 r0732S0N1536 r0732S1536N1172
theorem r0732 : (∑ j : Row, |coeff 732 j|) ≤ 8/10^11 :=
  close_row 732 (p:=r0732Packed) (d:=r0732Den) (b:=1213) r0732Bits r0732Scale (by decide) r0732S0N2708
#print axioms r0732
end HopfSpec.MixedReport.FrozenRows.RowBatch
