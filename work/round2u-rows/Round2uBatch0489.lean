import Round2uBatch0489P0
import Round2uBatch0489P1
import Round2uBatch0489P2
import Round2uBatch0489P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0489S0N1536 : Budget r0489Packed 489 r0489Den 0 1536 1808 := @join r0489Packed 489 r0489Den 0 768 768 517 1291 r0489Part0 r0489Part1
private theorem r0489S1536N1172 : Budget r0489Packed 489 r0489Den 1536 1172 1422 := @join r0489Packed 489 r0489Den 1536 768 404 1397 25 r0489Part2 r0489Part3
private theorem r0489S0N2708 : Budget r0489Packed 489 r0489Den 0 2708 3230 := @join r0489Packed 489 r0489Den 0 1536 1172 1808 1422 r0489S0N1536 r0489S1536N1172
theorem r0489 : (∑ j : Row, |coeff 489 j|) ≤ 8/10^11 :=
  close_row 489 (p:=r0489Packed) (d:=r0489Den) (b:=3230) r0489Bits r0489Scale (by decide) r0489S0N2708
#print axioms r0489
end HopfSpec.MixedReport.FrozenRows.RowBatch
