import Round2uBatch0701P0
import Round2uBatch0701P1
import Round2uBatch0701P2
import Round2uBatch0701P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0701S0N1536 : Budget r0701Packed 701 r0701Den 0 1536 1563 := @join r0701Packed 701 r0701Den 0 768 768 184 1379 r0701Part0 r0701Part1
private theorem r0701S1536N1172 : Budget r0701Packed 701 r0701Den 1536 1172 1383 := @join r0701Packed 701 r0701Den 1536 768 404 1358 25 r0701Part2 r0701Part3
private theorem r0701S0N2708 : Budget r0701Packed 701 r0701Den 0 2708 2946 := @join r0701Packed 701 r0701Den 0 1536 1172 1563 1383 r0701S0N1536 r0701S1536N1172
theorem r0701 : (∑ j : Row, |coeff 701 j|) ≤ 8/10^11 :=
  close_row 701 (p:=r0701Packed) (d:=r0701Den) (b:=2946) r0701Bits r0701Scale (by decide) r0701S0N2708
#print axioms r0701
end HopfSpec.MixedReport.FrozenRows.RowBatch
