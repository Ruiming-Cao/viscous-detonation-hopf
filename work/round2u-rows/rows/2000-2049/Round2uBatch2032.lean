import Round2uBatch2032P0
import Round2uBatch2032P1
import Round2uBatch2032P2
import Round2uBatch2032P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2032S0N1536 : Budget r2032Packed 2032 r2032Den 0 1536 96 := @join r2032Packed 2032 r2032Den 0 768 768 48 48 r2032Part0 r2032Part1
private theorem r2032S1536N1172 : Budget r2032Packed 2032 r2032Den 1536 1172 216 := @join r2032Packed 2032 r2032Den 1536 768 404 191 25 r2032Part2 r2032Part3
private theorem r2032S0N2708 : Budget r2032Packed 2032 r2032Den 0 2708 312 := @join r2032Packed 2032 r2032Den 0 1536 1172 96 216 r2032S0N1536 r2032S1536N1172
theorem r2032 : (∑ j : Row, |coeff 2032 j|) ≤ 8/10^11 :=
  close_row 2032 (p:=r2032Packed) (d:=r2032Den) (b:=312) r2032Bits r2032Scale (by decide) r2032S0N2708
#print axioms r2032
end HopfSpec.MixedReport.FrozenRows.RowBatch
