import Round2uBatch2076P0
import Round2uBatch2076P1
import Round2uBatch2076P2
import Round2uBatch2076P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2076S0N1536 : Budget r2076Packed 2076 r2076Den 0 1536 96 := @join r2076Packed 2076 r2076Den 0 768 768 48 48 r2076Part0 r2076Part1
private theorem r2076S1536N1172 : Budget r2076Packed 2076 r2076Den 1536 1172 181 := @join r2076Packed 2076 r2076Den 1536 768 404 156 25 r2076Part2 r2076Part3
private theorem r2076S0N2708 : Budget r2076Packed 2076 r2076Den 0 2708 277 := @join r2076Packed 2076 r2076Den 0 1536 1172 96 181 r2076S0N1536 r2076S1536N1172
theorem r2076 : (∑ j : Row, |coeff 2076 j|) ≤ 8/10^11 :=
  close_row 2076 (p:=r2076Packed) (d:=r2076Den) (b:=277) r2076Bits r2076Scale (by decide) r2076S0N2708
#print axioms r2076
end HopfSpec.MixedReport.FrozenRows.RowBatch
