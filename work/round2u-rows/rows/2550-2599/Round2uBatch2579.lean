import Round2uBatch2579P0
import Round2uBatch2579P1
import Round2uBatch2579P2
import Round2uBatch2579P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2579S0N1536 : Budget r2579Packed 2579 r2579Den 0 1536 96 := @join r2579Packed 2579 r2579Den 0 768 768 48 48 r2579Part0 r2579Part1
private theorem r2579S1536N1172 : Budget r2579Packed 2579 r2579Den 1536 1172 538 := @join r2579Packed 2579 r2579Den 1536 768 404 48 490 r2579Part2 r2579Part3
private theorem r2579S0N2708 : Budget r2579Packed 2579 r2579Den 0 2708 634 := @join r2579Packed 2579 r2579Den 0 1536 1172 96 538 r2579S0N1536 r2579S1536N1172
theorem r2579 : (∑ j : Row, |coeff 2579 j|) ≤ 8/10^11 :=
  close_row 2579 (p:=r2579Packed) (d:=r2579Den) (b:=634) r2579Bits r2579Scale (by decide) r2579S0N2708
#print axioms r2579
end HopfSpec.MixedReport.FrozenRows.RowBatch
