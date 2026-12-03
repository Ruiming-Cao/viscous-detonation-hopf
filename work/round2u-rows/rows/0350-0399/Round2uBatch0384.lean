import Round2uBatch0384P0
import Round2uBatch0384P1
import Round2uBatch0384P2
import Round2uBatch0384P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0384S0N1536 : Budget r0384Packed 384 r0384Den 0 1536 862 := @join r0384Packed 384 r0384Den 0 768 768 300 562 r0384Part0 r0384Part1
private theorem r0384S1536N1172 : Budget r0384Packed 384 r0384Den 1536 1172 589 := @join r0384Packed 384 r0384Den 1536 768 404 564 25 r0384Part2 r0384Part3
private theorem r0384S0N2708 : Budget r0384Packed 384 r0384Den 0 2708 1451 := @join r0384Packed 384 r0384Den 0 1536 1172 862 589 r0384S0N1536 r0384S1536N1172
theorem r0384 : (∑ j : Row, |coeff 384 j|) ≤ 8/10^11 :=
  close_row 384 (p:=r0384Packed) (d:=r0384Den) (b:=1451) r0384Bits r0384Scale (by decide) r0384S0N2708
#print axioms r0384
end HopfSpec.MixedReport.FrozenRows.RowBatch
