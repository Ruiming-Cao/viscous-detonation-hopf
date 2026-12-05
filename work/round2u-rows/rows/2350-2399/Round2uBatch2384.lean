import Round2uBatch2384P0
import Round2uBatch2384P1
import Round2uBatch2384P2
import Round2uBatch2384P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2384S0N1536 : Budget r2384Packed 2384 r2384Den 0 1536 96 := @join r2384Packed 2384 r2384Den 0 768 768 48 48 r2384Part0 r2384Part1
private theorem r2384S1536N1172 : Budget r2384Packed 2384 r2384Den 1536 1172 335 := @join r2384Packed 2384 r2384Den 1536 768 404 48 287 r2384Part2 r2384Part3
private theorem r2384S0N2708 : Budget r2384Packed 2384 r2384Den 0 2708 431 := @join r2384Packed 2384 r2384Den 0 1536 1172 96 335 r2384S0N1536 r2384S1536N1172
theorem r2384 : (∑ j : Row, |coeff 2384 j|) ≤ 8/10^11 :=
  close_row 2384 (p:=r2384Packed) (d:=r2384Den) (b:=431) r2384Bits r2384Scale (by decide) r2384S0N2708
#print axioms r2384
end HopfSpec.MixedReport.FrozenRows.RowBatch
