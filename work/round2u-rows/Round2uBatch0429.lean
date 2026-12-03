import Round2uBatch0429P0
import Round2uBatch0429P1
import Round2uBatch0429P2
import Round2uBatch0429P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0429S0N1536 : Budget r0429Packed 429 r0429Den 0 1536 1982 := @join r0429Packed 429 r0429Den 0 768 768 610 1372 r0429Part0 r0429Part1
private theorem r0429S1536N1172 : Budget r0429Packed 429 r0429Den 1536 1172 1349 := @join r0429Packed 429 r0429Den 1536 768 404 1324 25 r0429Part2 r0429Part3
private theorem r0429S0N2708 : Budget r0429Packed 429 r0429Den 0 2708 3331 := @join r0429Packed 429 r0429Den 0 1536 1172 1982 1349 r0429S0N1536 r0429S1536N1172
theorem r0429 : (∑ j : Row, |coeff 429 j|) ≤ 8/10^11 :=
  close_row 429 (p:=r0429Packed) (d:=r0429Den) (b:=3331) r0429Bits r0429Scale (by decide) r0429S0N2708
#print axioms r0429
end HopfSpec.MixedReport.FrozenRows.RowBatch
