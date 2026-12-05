import Round2uBatch2356P0
import Round2uBatch2356P1
import Round2uBatch2356P2
import Round2uBatch2356P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2356S0N1536 : Budget r2356Packed 2356 r2356Den 0 1536 96 := @join r2356Packed 2356 r2356Den 0 768 768 48 48 r2356Part0 r2356Part1
private theorem r2356S1536N1172 : Budget r2356Packed 2356 r2356Den 1536 1172 239 := @join r2356Packed 2356 r2356Den 1536 768 404 48 191 r2356Part2 r2356Part3
private theorem r2356S0N2708 : Budget r2356Packed 2356 r2356Den 0 2708 335 := @join r2356Packed 2356 r2356Den 0 1536 1172 96 239 r2356S0N1536 r2356S1536N1172
theorem r2356 : (∑ j : Row, |coeff 2356 j|) ≤ 8/10^11 :=
  close_row 2356 (p:=r2356Packed) (d:=r2356Den) (b:=335) r2356Bits r2356Scale (by decide) r2356S0N2708
#print axioms r2356
end HopfSpec.MixedReport.FrozenRows.RowBatch
