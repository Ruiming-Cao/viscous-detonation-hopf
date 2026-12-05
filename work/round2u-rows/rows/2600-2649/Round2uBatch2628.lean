import Round2uBatch2628P0
import Round2uBatch2628P1
import Round2uBatch2628P2
import Round2uBatch2628P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2628S0N1536 : Budget r2628Packed 2628 r2628Den 0 1536 96 := @join r2628Packed 2628 r2628Den 0 768 768 48 48 r2628Part0 r2628Part1
private theorem r2628S1536N1172 : Budget r2628Packed 2628 r2628Den 1536 1172 488 := @join r2628Packed 2628 r2628Den 1536 768 404 48 440 r2628Part2 r2628Part3
private theorem r2628S0N2708 : Budget r2628Packed 2628 r2628Den 0 2708 584 := @join r2628Packed 2628 r2628Den 0 1536 1172 96 488 r2628S0N1536 r2628S1536N1172
theorem r2628 : (∑ j : Row, |coeff 2628 j|) ≤ 8/10^11 :=
  close_row 2628 (p:=r2628Packed) (d:=r2628Den) (b:=584) r2628Bits r2628Scale (by decide) r2628S0N2708
#print axioms r2628
end HopfSpec.MixedReport.FrozenRows.RowBatch
