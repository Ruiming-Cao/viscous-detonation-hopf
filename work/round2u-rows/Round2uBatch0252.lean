import Round2uBatch0252P0
import Round2uBatch0252P1
import Round2uBatch0252P2
import Round2uBatch0252P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0252S0N1536 : Budget r0252Packed 252 r0252Den 0 1536 978 := @join r0252Packed 252 r0252Den 0 768 768 385 593 r0252Part0 r0252Part1
private theorem r0252S1536N1172 : Budget r0252Packed 252 r0252Den 1536 1172 600 := @join r0252Packed 252 r0252Den 1536 768 404 575 25 r0252Part2 r0252Part3
private theorem r0252S0N2708 : Budget r0252Packed 252 r0252Den 0 2708 1578 := @join r0252Packed 252 r0252Den 0 1536 1172 978 600 r0252S0N1536 r0252S1536N1172
theorem r0252 : (∑ j : Row, |coeff 252 j|) ≤ 8/10^11 :=
  close_row 252 (p:=r0252Packed) (d:=r0252Den) (b:=1578) r0252Bits r0252Scale (by decide) r0252S0N2708
#print axioms r0252
end HopfSpec.MixedReport.FrozenRows.RowBatch
