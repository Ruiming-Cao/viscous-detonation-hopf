import Round2uBatch2525P0
import Round2uBatch2525P1
import Round2uBatch2525P2
import Round2uBatch2525P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2525S0N1536 : Budget r2525Packed 2525 r2525Den 0 1536 96 := @join r2525Packed 2525 r2525Den 0 768 768 48 48 r2525Part0 r2525Part1
private theorem r2525S1536N1172 : Budget r2525Packed 2525 r2525Den 1536 1172 3481 := @join r2525Packed 2525 r2525Den 1536 768 404 48 3433 r2525Part2 r2525Part3
private theorem r2525S0N2708 : Budget r2525Packed 2525 r2525Den 0 2708 3577 := @join r2525Packed 2525 r2525Den 0 1536 1172 96 3481 r2525S0N1536 r2525S1536N1172
theorem r2525 : (∑ j : Row, |coeff 2525 j|) ≤ 8/10^11 :=
  close_row 2525 (p:=r2525Packed) (d:=r2525Den) (b:=3577) r2525Bits r2525Scale (by decide) r2525S0N2708
#print axioms r2525
end HopfSpec.MixedReport.FrozenRows.RowBatch
